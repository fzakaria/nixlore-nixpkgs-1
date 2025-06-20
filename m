From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-layer-shell: 0.9.1 -> 0.9.2
Date: Fri, 20 Jun 2025 12:31:20 +0000
Message-ID: <409607.c2991393674@nixpkgs.nixlore.dev>
In-Reply-To: <409607@nixpkgs.nixlore.dev>
References: <409607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409607#issuecomment-2991393674
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409607`
Commit: `4132cedd58c01258ff6e15db6c3ee8b16250b81e`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- xmonad_log_applet_xfce

  :x: 2 packages failed to build:

- pix
- sfwbar

  :white_check_mark: 147 packages built:

- ags
- ags_1
- anyrun
- astal.astal3
- astal.gjs
- avizo
- blueberry
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- discover-overlay
- discover-overlay.dist
- eww
- gbar
- greetd.gtkgreet
- gtk-layer-shell
- gtk-layer-shell.dev
- gtk-layer-shell.devdoc
- haskellPackages.gi-gtk-layer-shell
- haskellPackages.gi-gtk-layer-shell.doc
- hypnotix
- ironbar
- lightdm-slick-greeter
- mate.atril
- mate.caja
- mate.caja-dropbox
- mate.caja-extensions
- mate.caja-with-extensions
- mate.engrampa
- mate.mate-applets
- mate.mate-control-center
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon-wrapped
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-user-share
- mate.mate-utils
- mate.mate-wayland-session
- mate.python-caja
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nwg-bar
- nwg-clipman
- nwg-clipman.dist
- nwg-displays
- nwg-displays.dist
- nwg-dock
- nwg-dock-hyprland
- nwg-drawer
- nwg-hello
- nwg-hello.dist
- nwg-launchers
- nwg-menu
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- python312Packages.python-xapp
- python313Packages.python-xapp
- sc-controller
- sc-controller.dist
- sirula
- sticky
- sway-easyfocus
- swaynotificationcenter
- swaysettings
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- warpinator
- waybar
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wlogout
- wlogout.man
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xfce.thunar
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.thunar-media-tags-plugin
- xfce.thunar-vcs-plugin
- xfce.thunar.dev
- xfce.xfce4-battery-plugin
- xfce.xfce4-clipman-plugin
- xfce.xfce4-cpufreq-plugin
- xfce.xfce4-cpugraph-plugin
- xfce.xfce4-dict
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-docklike-plugin
- xfce.xfce4-eyes-plugin
- xfce.xfce4-fsguard-plugin
- xfce.xfce4-genmon-plugin
- xfce.xfce4-i3-workspaces-plugin
- xfce.xfce4-mailwatch-plugin
- xfce.xfce4-mpc-plugin
- xfce.xfce4-netload-plugin
- xfce.xfce4-notes-plugin
- xfce.xfce4-notifyd
- xfce.xfce4-notifyd.dev
- xfce.xfce4-panel
- xfce.xfce4-panel.dev
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-pulseaudio-plugin
- xfce.xfce4-screensaver
- xfce.xfce4-screensaver.dev
- xfce.xfce4-screenshooter
- xfce.xfce4-sensors-plugin
- xfce.xfce4-session
- xfce.xfce4-session.dev
- xfce.xfce4-settings
- xfce.xfce4-settings.dev
- xfce.xfce4-systemload-plugin
- xfce.xfce4-terminal
- xfce.xfce4-time-out-plugin
- xfce.xfce4-timer-plugin
- xfce.xfce4-verve-plugin
- xfce.xfce4-weather-plugin
- xfce.xfce4-whiskermenu-plugin
- xfce.xfce4-windowck-plugin
- xfce.xfce4-xkb-plugin
- xfce.xfdesktop
- xfce.xfdesktop.dev
- xmonad_log_applet_mate
- xreader
- xviewer
- zoom-us

---

Error logs: `x86_64-linux`

sfwbar
<pre>[89/117] Compiling C object libsfwbar.so.p/src_gui_pageritem.c.o
[90/117] Compiling C object libsfwbar.so.p/src_gui_taskbarpopup.c.o
[91/117] Compiling C object libsfwbar.so.p/src_gui_flowgrid.c.o
[92/117] Compiling C object libsfwbar.so.p/src_gui_bar.c.o
[93/117] Compiling C object libsfwbar.so.p/src_config_switcher.c.o
[94/117] Compiling C object libsfwbar.so.p/src_config_placer.c.o
[95/117] Compiling C object libsfwbar.so.p/src_config_base.c.o
[96/117] Compiling C object libsfwbar.so.p/src_config_init.c.o
[97/117] Compiling C object libsfwbar.so.p/src_gui_trayitem.c.o
[98/117] Compiling C object libsfwbar.so.p/src_config_scanner.c.o
[99/117] Compiling C object libsfwbar.so.p/src_config_toplevel.c.o
[100/117] Compiling C object libsfwbar.so.p/src_gui_scaleimage.c.o
[101/117] Compiling C object idle.so.p/modules_idle.c.o
[102/117] Compiling C object libsfwbar.so.p/src_ipc_wayfire.c.o
[103/117] Linking target libsfwbar.so
FAILED: libsfwbar.so
gcc  -o libsfwbar.so libsfwbar.so.p/meson-generated_.._wlr-foreign-toplevel-management-unstable-v1.c.o libsfwbar.so.p/meson-generated_.._xdg-output-unstable-v1.c.o libsfwbar.so.p/meson-generated_.._wlr-layer-shell-unstable-v1.c.o libsfwbar.so.p/meson-generated_.._cosmic-workspace-unstable-v1.c.o libsfwbar.so.p/src_action.c.o libsfwbar.so.p/src_actionlib.c.o libsfwbar.so.p/src_appinfo.c.o libsfwbar.so.p/src_client.c.o libsfwbar.so.p/src_expr.c.o libsfwbar.so.p/src_exprlib.c.o libsfwbar.so.p/src_module.c.o libsfwbar.so.p/src_mpd.c.o libsfwbar.so.p/src_scanner.c.o libsfwbar.so.p/src_signal.c.o libsfwbar.so.p/src_sni.c.o libsfwbar.so.p/src_sniitem.c.o libsfwbar.so.p/src_snimenu.c.o libsfwbar.so.p/src_trigger.c.o libsfwbar.so.p/src_wayland.c.o libsfwbar.so.p/src_window.c.o libsfwbar.so.p/src_wintree.c.o libsfwbar.so.p/src_workspace.c.o libsfwbar.so.p/src_gui_bar.c.o libsfwbar.so.p/src_gui_basewidget.c.o libsfwbar.so.p/src_gui_button.c.o libsfwbar.so.p/src_gui_cchart.c.o libsfwbar.so.p/src_gui_chart.c.o libsfwbar.so.p/src_gui_css.c.o libsfwbar.so.p/src_gui_flowgrid.c.o libsfwbar.so.p/src_gui_flowitem.c.o libsfwbar.so.p/src_gui_grid.c.o libsfwbar.so.p/src_gui_image.c.o libsfwbar.so.p/src_gui_label.c.o libsfwbar.so.p/src_gui_menu.c.o libsfwbar.so.p/src_gui_monitor.c.o libsfwbar.so.p/src_gui_pager.c.o libsfwbar.so.p/src_gui_pageritem.c.o libsfwbar.so.p/src_gui_popup.c.o libsfwbar.so.p/src_gui_scale.c.o libsfwbar.so.p/src_gui_scaleimage.c.o libsfwbar.so.p/src_gui_switcher.c.o libsfwbar.so.p/src_gui_switcheritem.c.o libsfwbar.so.p/src_gui_taskbar.c.o libsfwbar.so.p/src_gui_taskbaritem.c.o libsfwbar.so.p/src_gui_taskbarpager.c.o libsfwbar.so.p/src_gui_taskbarpopup.c.o libsfwbar.so.p/src_gui_taskbarshell.c.o libsfwbar.so.p/src_gui_tray.c.o libsfwbar.so.p/src_gui_trayitem.c.o libsfwbar.so.p/src_config_base.c.o libsfwbar.so.p/src_config_init.c.o libsfwbar.so.p/src_config_layout.c.o libsfwbar.so.p/src_config_placer.c.o libsfwbar.so.p/src_config_scanner.c.o libsfwbar.so.p/src_config_switcher.c.o libsfwbar.so.p/src_config_toplevel.c.o libsfwbar.so.p/src_ipc_cosmic-workspaces.c.o libsfwbar.so.p/src_ipc_foreign-toplevel.c.o libsfwbar.so.p/src_ipc_hyprland.c.o libsfwbar.so.p/src_ipc_sway.c.o libsfwbar.so.p/src_ipc_wayfire.c.o libsfwbar.so.p/src_util_file.c.o libsfwbar.so.p/src_util_json.c.o libsfwbar.so.p/src_util_string.c.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,libsfwbar.so -Wl,--start-group /nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgtk-3.so /nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib/libgdk-3.so /nix/store/0gl1az5qg24bs9wa9yb61fcva2n83ppa-pango-1.56.3/lib/libpangocairo-1.0.so /nix/store/0gl1az5qg24bs9wa9yb61fcva2n83ppa-pango-1.56.3/lib/libpango-1.0.so /nix/store/rmmzg5ya2p00mx4izia5ajdy8knrs7pw-harfbuzz-10.2.0/lib/libharfbuzz.so /nix/store/s8xrknsj6dladjskmsvnmcd0ygz8mmdy-at-spi2-core-2.56.2/lib/libatk-1.0.so /nix/store/af4c116v6rp7zswa0y7jlsixjvxs2m7p-cairo-1.18.2/lib/libcairo-gobject.so /nix/store/af4c116v6rp7zswa0y7jlsixjvxs2m7p-cairo-1.18.2/lib/libcairo.so /nix/store/3zk8c183cpsraqaqr07ahg9bxdpss8xr-gdk-pixbuf-2.42.12/lib/libgdk_pixbuf-2.0.so /nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgio-2.0.so /nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgobject-2.0.so /nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libglib-2.0.so -L/nix/store/xl3d5aczk5wxvhrlrzs4ayrhnsmn8ib3-gtk+3-3.24.49/lib -L/nix/store/s8xrknsj6dladjskmsvnmcd0ygz8mmdy-at-spi2-core-2.56.2/lib -L/nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib -L/nix/store/af4c116v6rp7zswa0y7jlsixjvxs2m7p-cairo-1.18.2/lib -L/nix/store/3zk8c183cpsraqaqr07ahg9bxdpss8xr-gdk-pixbuf-2.42.12/lib -L/nix/store/0gl1az5qg24bs9wa9yb61fcva2n83ppa-pango-1.56.3/lib -L/nix/store/rmmzg5ya2p00mx4izia5ajdy8knrs7pw-harfbuzz-10.2.0/lib -lz -Wl,--export-dynamic /nix/store/8j6yqx8qfl0g1nwbshq3502hzv36gai6-glib-2.84.2/lib/libgmodule-2.0.so -pthread /nix/store/cf2jxw2kfzx8mjl8yflfaphf6mp0jlns-gtk-layer-shell-0.9.2/lib/libgtk-layer-shell.so /nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib/libwayland-client.so /nix/store/8lc0vxn9y65p34b8x4w5mkian2f0vaxi-json-c-0.18/lib/libjson-c.so -lrt -Wl,--end-group
/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: libsfwbar.so.p/meson-generated_.._wlr-layer-shell-unstable-v1.c.o:(.data.rel+0x48): undefined reference to `xdg_popup_interface'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.</pre>
