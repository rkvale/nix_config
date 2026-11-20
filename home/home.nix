{  inputs, config, pkgs, ...}: 
{
  imports = [
    #./hyprland.nix
    ./programs/swww.nix
    # som sagt bruker jeg jo ikke neovim lengre
    # ./programs/neovim.nix
    ./programs/alacritty.nix
    # ./programs/river.nix
    ./programs/niri.nix
    ./programs/kitty.nix
    ./programs/waybar02.nix
    #./programs/waybar.nix
    ./programs/zathura.nix
    ./programs/helix.nix
  ];

  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "runek";
  home.homeDirectory = "/home/runek";
  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    GOPRIVATE = "github.com/managenordic/*";
  };

  #wlogout config files
  home.file.".config/wlogout/" = {
    source = ./dotfiles/wlogout;
    recursive = true;
  };
  # programs.fish.shellAliases.nrs = "nh os switch ~/Documents/nix_config";

  
  # hyprlock config file
   # home.file.".config/hypr/hyprlock.conf" = {
   #  source = ./dotfiles/hypr/hyprlock.conf;
   # recursive = true;
   # executable = true;
   # };

  services.awww = {
    enable = true;
  };

  xdg.portal =  {
    enable = true;
    xdgOpenUsePortal = true;
  };
 
  home.keyboard = {
   layout = "no";
      options = [
        "caps:swapescape"
      ];
    };

  programs.zoxide = {
    enableFishIntegration = true;
    enable = true;
    options = [
      "--cmd"
      "cd"
    ];
  };

  programs.git = {
      enable = true;
      settings = {
        user = {
          name = "rkvale";
          email = "rune@kvale.io";
        };
        # userName = "rkvale";
        # userEmail = "rune@kvale.io";
        # extraConfig = {
          pull.rebase = true;
          url."ssh://git@github.com:managenordic/".insteadOf = "https://github.com/managenordic/";
        # };
      };
      includes = [
        {
          condition = "gitdir:~/Documents/2S/Kunder/SP/repo/";
          contents.user = {
            name = "spharune";
            email = "harune@sykehuspartner.no";
          };
        }
      ];
    };

  
  programs.fuzzel.enable = true;
  
  programs.fish = {
    enable = true;
    functions = {
      fish_greeting.body = "";
      starship_transient_prompt_func.body = "starship module character";
    };
    shellAliases ={
        ltr = "ls -ltr";
        la = "ls -A";

        # Git
        ga = "git add -A";
        gm = "git commit -S -m";      
    };
  };

  programs.starship = {
    enable = true;
    # settings = pkgs.lib.importTOML starship.toml;
    enableTransience = true;
    settings = {
      username = {
        show_always = true;
        #style_user = "bg:#9A348E";
        #style_root = "bg:#9A348E";
        #format = "[$user ]($style)";
        format = "[$user]($style)@";
        disabled = false;
      };
      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[✖](bold red)";
      };
      cmd_duration = {
        format = "took [$duration]($style) ";
        style = "bold yellow";
        disabled = false;
      };

      hostname.format = "[$hostname]($style) in ";
      nix_shell = {
        format = "[$state$symbol]($style) ";
        symbol = "❄️";
        #symbol = "❄️";
        pure_msg = "pure ";
        impure_msg = "";
      };

      battery = {
        full_symbol = "🔋 ";
        charging_symbol = "⚡️ ";
        discharging_symbol = "💀 ";
      };  
      git_status = {
        format = "$all_status$ahead_behind ";
        ahead = "[⬆](bold purple) ";
        behind = "[⬇](bold purple) ";
        staged = "[✚](green) ";
        deleted = "[✖](red) ";
        renamed = "[➜](purple) ";
        stashed = "[✭](cyan) ";
        untracked = "[◼](white) ";
        modified = "[✱](blue)";
        conflicted = "[═](yellow)";
        diverged = "⇕ ";
        up_to_date = "";
      };



    };
  };

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.catppuccin-cursors
  home.stateVersion = "23.11";

  home.pointerCursor = {
    gtk.enable = true;
    #package = pkgs.catppuccin-cursors.mochaMauve;
    #name = "MochaMauve";
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Amber";
    #name = "Bibata-Modern-Classic";
    size = 16;
  };

  gtk = {
    enable = true;

    font.name = "Iosevka Nerd Font";
    font.size = 11;

    # theme.name = "Flat-Remix-GTK-Grey-Darkest";
    # theme.package = pkgs.flat-remix-gtk;

    iconTheme.name = "Adwaita";
    iconTheme.package = pkgs.adwaita-icon-theme;
    #iconTheme.package = pkgs.gnome.adwaita-icon-theme;

    # Only available since 4.0 apparently.
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  # Let Home Manager install and manage itself.
  #programs.home-manager.enable = true;

  home.packages = with pkgs; [
    #ddpkgs.wireguard-tools
     (
      let
        fenix = inputs.fenix.packages.x86_64-linux;
      in
      fenix.combine [
        (fenix.stable.withComponents [
          "rustc"
          "rust-std"
          "rust-src"
          "rust-docs"

          "cargo"
          "clippy"

          "llvm-tools"
         ])
       fenix.latest.rustfmt
       fenix.rust-analyzer
      ]
    )
  
    typst
    rage
    sops
    go
    gcc
    tidal-hifi
    nh # for å rydde litt i nixos :-)
    swappy # editere bilder
    #zathura             	# command line pdf viewer
    jq # json prettyfier
    moreutils
    # bruno
    # texliveFull
    #hyprlock
    hypridle
    #hyprpaper
    #flameshot
    yubikey-manager
    wayfreeze
    grim
    slurp
    obsidian
    geeqie #image viewer
    # swappy
    #hyprshot
    # openfortivpn
    dnsutils
    unzip
    zip
    p7zip
    brightnessctl
    #insomnia
    #postman
    # signal desktop
    signal-desktop
    reveal-md
    # element-desktop
    # swaybg
    protonmail-desktop
    tofi
    #zulu
    libreoffice-fresh    #add this again
    #wleave
    #waylogout
    wlogout
    virtio-win
    remmina
    pkgs.taskwarrior3
    wl-clipboard
    drawio  # visio alternativ
    #pkgs.virt-manager
    #pkgs.citrix_workspace
    # pkgs.cups
  ];
  #programs.taskwarrior.enable = true;
  #programs.tofi.enable = true;
  #programs.system-config-printer.enable = true;
  #services.printing.enable = true;
  #programs.alacritty.enable = true;
  # programs.alacritty.settings =
  #   {
  #     ipc_socket = false;
  # window = {
  #       padding.x = 2;
  #       padding.y = 0;
  #       decorations = "None";
  #       dynamic_title = true;
  #     };
  #     font.normal.family = "JetBrainsMono NF";
  #     font.size = 12.75;
  # };
}
