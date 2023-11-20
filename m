From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libgtop: 2.41.1 -> 2.41.2
Date: Mon, 20 Nov 2023 16:50:45 +0000
Message-ID: <268759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268759
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Description of changes

https://download.gnome.org/sources/libgtop/2.41/libgtop-2.41.2.news

https://gitlab.gnome.org/GNOME/libgtop/-/compare/2.41.1...2.41.2

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

----

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- xfce.xfce4-embed-plugin
- xfce.xfce4-namebar-plugin
- xmonad_log_applet_xfce

  193 packages built:

- bamf
- bamf.dev
- bamf.devdoc
- blueberry
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.nemo
- cinnamon.nemo-fileroller
- cinnamon.nemo-python
- cinnamon.nemo-with-extensions
- cinnamon.nemo.dev
- cinnamon.pix
- cinnamon.warpinator
- cinnamon.xapp
- cinnamon.xapp.dev
- cinnamon.xreader
- cinnamon.xviewer
- das_watchdog
- electricsheep
- gnome-console
- gnome-usage
- gnome.gnome-applets
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-nettool
- gnome.gnome-system-monitor
- gnome.metacity
- gnomeExtensions.system-monitor
- gnomeExtensions.tophat
- gnomeExtensions.vitals
- hypnotix
- libgtop
- libgtop.dev
- lightdm-slick-greeter
- mate.marco
- mate.mate-applets
- mate.mate-control-center
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-settings-daemon-wrapped
- mate.mate-system-monitor
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-utils
- monitor
- nemiver
- openrgb-plugin-hardwaresync
- openrgb-with-all-plugins
- pantheon-tweaks
- pantheon.elementary-dock
- pantheon.elementary-dock.dev
- pantheon.elementary-files
- pantheon.elementary-files.dev
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- plank
- plata-theme
- psensor
- python310Packages.xapp
- python311Packages.xapp
- rofi-top
- sticky
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- wingpanel-indicator-ayatana
- xed-editor
- xfce.exo
- xfce.exo.dev
- xfce.garcon
- xfce.garcon.dev
- xfce.libxfce4ui
- xfce.libxfce4ui.dev
- xfce.orage
- xfce.orage.dev
- xfce.parole
- xfce.parole.dev
- xfce.ristretto
- xfce.ristretto.dev
- xfce.thunar
- xfce.thunar-archive-plugin
- xfce.thunar-archive-plugin.dev
- xfce.thunar-dropbox-plugin
- xfce.thunar-media-tags-plugin
- xfce.thunar-media-tags-plugin.dev
- xfce.thunar-volman
- xfce.thunar-volman.dev
- xfce.thunar.dev
- xfce.xfburn
- xfce.xfburn.dev
- xfce.xfce4-appfinder
- xfce.xfce4-appfinder.dev
- xfce.xfce4-battery-plugin
- xfce.xfce4-battery-plugin.dev
- xfce.xfce4-clipman-plugin
- xfce.xfce4-clipman-plugin.dev
- xfce.xfce4-cpufreq-plugin
- xfce.xfce4-cpufreq-plugin.dev
- xfce.xfce4-cpugraph-plugin
- xfce.xfce4-cpugraph-plugin.dev
- xfce.xfce4-datetime-plugin
- xfce.xfce4-datetime-plugin.dev
- xfce.xfce4-dict
- xfce.xfce4-dict.dev
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-eyes-plugin
- xfce.xfce4-fsguard-plugin
- xfce.xfce4-genmon-plugin
- xfce.xfce4-i3-workspaces-plugin
- xfce.xfce4-mailwatch-plugin
- xfce.xfce4-mpc-plugin
- xfce.xfce4-netload-plugin
- xfce.xfce4-netload-plugin.dev
- xfce.xfce4-notes-plugin
- xfce.xfce4-notifyd
- xfce.xfce4-notifyd.dev
- xfce.xfce4-panel
- xfce.xfce4-panel-profiles
- xfce.xfce4-panel-profiles.dev
- xfce.xfce4-panel.dev
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-pulseaudio-plugin
- xfce.xfce4-pulseaudio-plugin.dev
- xfce.xfce4-screensaver
- xfce.xfce4-screensaver.dev
- xfce.xfce4-screenshooter
- xfce.xfce4-screenshooter.dev
- xfce.xfce4-sensors-plugin
- xfce.xfce4-session
- xfce.xfce4-session.dev
- xfce.xfce4-settings
- xfce.xfce4-settings.dev
- xfce.xfce4-systemload-plugin
- xfce.xfce4-taskmanager
- xfce.xfce4-taskmanager.dev
- xfce.xfce4-terminal
- xfce.xfce4-terminal.dev
- xfce.xfce4-time-out-plugin
- xfce.xfce4-time-out-plugin.dev
- xfce.xfce4-timer-plugin
- xfce.xfce4-verve-plugin
- xfce.xfce4-verve-plugin.dev
- xfce.xfce4-weather-plugin
- xfce.xfce4-whiskermenu-plugin
- xfce.xfce4-whiskermenu-plugin.dev
- xfce.xfce4-windowck-plugin
- xfce.xfce4-xkb-plugin
- xfce.xfce4-xkb-plugin.dev
- xfce.xfdashboard
- xfce.xfdashboard.dev
- xfce.xfdesktop
- xfce.xfdesktop.dev
- xfce.xfwm4
- xfce.xfwm4.dev
- xmonad_log_applet_mate
- xplayer
- zrythm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268759
base-commit: 0b50d6183e9db9742ce5e4defb5eecef26c7c37e
