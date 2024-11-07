From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Thu, 07 Nov 2024 13:43:23 +0000
Message-ID: <354205.rc1832704745@nixpkgs.nixlore.dev>
In-Reply-To: <354205.rc1832696307@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.rc1832696307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1832704745
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    lxqt-build-tools
> +    pkg-config
> +    qttools
> +    wrapQtAppsHook

``` console
$ find /nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/bin
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/bin/startlxqtwayland
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/bin/.startlxqtwayland-wrapped
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/nix-support
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/nix-support/propagated-user-env-packages
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/desk.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/menu.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/themerc
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/iconify.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/shade.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/desk_toggled.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/max_toggled_hover.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/max.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/close.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/max_toggled.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent-dark/openbox-3/shade_toggled.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/desk.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/menu.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/themerc
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/iconify.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/shade.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/desk_toggled.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/max_toggled_hover.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/max.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/close.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/max_toggled.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/themes/Vent/openbox-3/shade_toggled.xbm
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wallpapers
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wallpapers/origami-dark-labwc.png
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc/themerc-override
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc/rc.xml
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc/autostart
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc/menu.xml
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc/themerc
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc/environment
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/labwc/README
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/firstrun
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/firstrun/autostart
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/lxqt-niri.kdl
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/lxqt-river-init
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/lxqt-hyprland.conf
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/lxqt-wayfire.ini
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/wayland/lxqt-sway.config
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/graphics
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/lxqt/graphics/lxqt-labwc.png
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/wayland-sessions
/nix/store/2n94zzjk7gpifn6qpgs8d8w7sns67fym-lxqt-wayland-session-0.1.0/share/wayland-sessions/lxqt-wayland.desktop
```

`bin/.startlxqtwayland-wrapped` is a shell script
