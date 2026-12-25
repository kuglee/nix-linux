{ pkgs, ... }:

{
  home.stateVersion = "26.05";

  home.username = "kuglee";
  home.homeDirectory = "/home/kuglee";

  home.packages = [
    pkgs.wl-clipboard
    pkgs.hyprlauncher
  ];

  imports = [
    ./ghostty.nix
    ./git.nix
    ./intellij
    ./phpantom.nix
    ./rtorrent.nix
    ./swiftformat.nix
    ./yazi.nix
    ./zsh.nix
    ./keyboard-layout-linux.nix
    ./hyprland
    ./waybar.nix
  ];

  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    # Not used
    desktop = null;
    music = null;
    publicShare = null;
    templates = null;
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "brave-browser.desktop";
      "x-scheme-handler/http" = "brave-browser.desktop";
      "x-scheme-handler/https" = "brave-browser.desktop";
      "image/png" = "qimgv.desktop";
      "image/jpeg" = "qimgv.desktop";
      "image/webp" = "qimgv.desktop";
      "image/gif" = "qimgv.desktop";
    };
  };
}
