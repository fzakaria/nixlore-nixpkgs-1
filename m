From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfce.xfce4-dev-tools: Remove unused xdtEnvHook
Date: Sun, 27 Oct 2024 23:55:19 +0000
Message-ID: <351781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351781
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `grep -nr envHooks` run shows that nothing picks up `envHooks`. automake's setup-hook should already take care of `ACLOCAL_PATH`.

Fixes: 046f091e0d98

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- xmonad_log_applet_xfce

  :white_check_mark: 123 packages built:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-user-indicator-redux
- caffeine-ng
- fastfetch
- fastfetch.man
- lightdm-gtk-greeter
- pragha
- xfce.catfish
- xfce.catfish.dist
- xfce.exo
- xfce.exo.dev
- xfce.garcon
- xfce.garcon.dev
- xfce.gigolo
- xfce.gigolo.dev
- xfce.libxfce4ui
- xfce.libxfce4ui.dev
- xfce.libxfce4util
- xfce.libxfce4util.dev
- xfce.libxfce4windowing
- xfce.libxfce4windowing.dev
- xfce.mousepad
- xfce.mousepad.dev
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
- xfce.tumbler
- xfce.tumbler.dev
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
- xfce.xfce4-dev-tools
- xfce.xfce4-dev-tools.dev
- xfce.xfce4-dict
- xfce.xfce4-dict.dev
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-docklike-plugin
- xfce.xfce4-docklike-plugin.dev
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
- xfce.xfce4-volumed-pulse
- xfce.xfce4-volumed-pulse.dev
- xfce.xfce4-weather-plugin
- xfce.xfce4-whiskermenu-plugin
- xfce.xfce4-whiskermenu-plugin.dev
- xfce.xfce4-windowck-plugin
- xfce.xfce4-xkb-plugin
- xfce.xfce4-xkb-plugin.dev
- xfce.xfconf
- xfce.xfconf.dev
- xfce.xfdashboard
- xfce.xfdashboard.dev
- xfce.xfdesktop
- xfce.xfdesktop.dev
- xfce.xfmpc
- xfce.xfmpc.dev
- xfce.xfwm4
- xfce.xfwm4.dev

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351781
base-commit: e4735dbdda8288aef24141f3ae8848a14f06fe08
