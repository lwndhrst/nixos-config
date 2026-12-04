{ pkgs, user, ... }:

let
  modules = import ../../modules;

in {
  imports = with modules; [ 
    fzf
    ghostty
    hypr
    kitty
    neovim
    quickshell
    rclone
    tofi
    wezterm
    zathura
    # zotero
    zsh
  ];

  home = {
    username = "${user}";
    homeDirectory = "/home/${user}";

    packages = with pkgs; [
      # system
      kdePackages.dolphin
      kdePackages.kio
      kdePackages.kio-extras
      kdePackages.qtsvg
      kdePackages.qtwayland
      kdePackages.qt6ct
      pavucontrol
      wl-clipboard

      # apps
      anki-bin
      ausweisapp
      azahar
      blender
      calibre
      firefox
      fontforge-gtk
      freerdp
      gimp3
      libreoffice
      # librewolf
      lutris
      mangohud
      # stable.meshlab
      obs-studio
      portfolio
      ppsspp-sdl-wayland
      # teamspeak6-client
      teamspeak3                      # from ts3-noweb flake
      thunderbird
      tor-browser
      vlc
      winetricks
      wineWow64Packages.stableFull
      # wineWow64Packages.waylandFull
      webcord

      # cli
      fd
      git
      git-lfs
      p7zip
      ranger
      ripgrep
      unzip
      wget
      zip

      # dev
      godot_4_7
      lua-language-server
      nil
      renderdoc

      # uni
      eduvpn-client

      # scripts
      custom.scripts.override-rose-pine-colors
    ];

    pointerCursor = {
      enable = true;
      package = pkgs.vanilla-dmz;
      name = "Vanilla-DMZ";
      size = 24;
    };

    sessionVariables = {
      EDITOR = "nvim";

      # wayland
      NIXOS_OZONE_WL = 1;
      ANKI_WAYLAND = 1;

      # qt
      QT_QPA_PLATFORMTHEME = "qt6ct";
    };

    stateVersion = "24.05";
  };

  gtk = {
    enable = true;
    theme = {
      package = pkgs.gnome-themes-extra;
      name = "Adwaita-dark";
    };
    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };

    gtk4.theme = null;
  };

  qt = {
    enable = true;
  };
}
