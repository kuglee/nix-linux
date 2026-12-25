{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-jetbrains-plugins = {
      url = "github:nix-community/nix-jetbrains-plugins";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, nix-jetbrains-plugins, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        ({ lib, pkgs, ... }:
        let
          ideaWithPlugins = (nix-jetbrains-plugins.lib.buildIdeWithPlugins pkgs (pkgs.intellij-idea or pkgs.jetbrains.idea) [
            "IdeaVIM"
            "com.github.erotourtes.harpoon"
            "com.vermouthx.xcode-theme"
            "com.jetbrains.php"
          ]).overrideAttrs (old: {
            disallowedReferences = [ ];
          });
        in
        {
          programs.zsh.enable = true;
          users.users.kuglee.shell = pkgs.zsh;

          environment.systemPackages = [ ideaWithPlugins ];

          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            # Existing files are renamed to *.backup instead of blocking the switch
            backupFileExtension = "backup";
            extraSpecialArgs = {
              # e.g. "2026.3", used for the settings folder name
              intellijVersion = lib.versions.majorMinor ideaWithPlugins.version;
            };
            users.kuglee = ./home/linux.nix;
          };
        })
      ];
    };
  };
}
