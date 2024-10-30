From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] xwayland: 24.1.0 -> 24.1.4
Date: Wed, 30 Oct 2024 15:52:40 +0000
Message-ID: <352314.c2447617653@nixpkgs.nixlore.dev>
In-Reply-To: <352314@nixpkgs.nixlore.dev>
References: <352314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352314#issuecomment-2447617653
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352314`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- gnomeExtensions.easyScreenCast
- xmonad_log_applet

  :x: 6 packages failed to build:

- houdini
- plasticity
- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist

  :white_check_mark: 216 packages built:

- adapta-gtk-theme
- bottles
- bottles-unwrapped
- breath-theme
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-desktop
- budgie.budgie-desktop-with-plugins
- budgie.budgie-gsettings-overrides
- budgiePlugins.budgie-analogue-clock-applet
- budgiePlugins.budgie-user-indicator-redux
- cage
- cagebreak
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.muffin
- cinnamon.muffin.dev
- cinnamon.muffin.man
- colloid-kde
- colloid-kde.sddm
- cosmic-comp
- cosmic-comp.debug
- dwl
- dwl.man
- gamescope
- gnome-browser-connector
- gnome.gdm
- gnome.gdm.debug
- gnome.gdm.dev
- gnome.gnome-applets
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-panel
- gnome.gnome-panel-with-modules
- gnome.gnome-panel.dev
- gnome.gnome-panel.man
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-tweaks
- gnome.mutter
- gnome.mutter.debug
- gnome.mutter.dev
- gnome.mutter.devdoc
- gnome.mutter.man
- gnome.mutter43 (pantheon.mutter)
- gnome.mutter43.debug (pantheon.mutter.debug)
- gnome.mutter43.dev (pantheon.mutter.dev)
- gnome.mutter43.devdoc (pantheon.mutter.devdoc)
- gnome.mutter43.man (pantheon.mutter.man)
- gnome.nixos-gsettings-overrides
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- graphite-kde-theme
- grimblast
- gruvbox-gtk-theme
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprpicker
- hyprshade
- hyprshade.dist
- hyprshot
- kdePackages.qwlroots (qt6Packages.qwlroots)
- kdePackages.waylib (qt6Packages.waylib)
- kdePackages.waylib.bin (qt6Packages.waylib.bin)
- kdePackages.waylib.dev (qt6Packages.waylib.dev)
- labwc
- labwc.man
- latte-dock
- layan-kde
- libsForQt5.applet-window-appmenu (plasma5Packages.applet-window-appmenu)
- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.kde-cli-tools (plasma5Packages.kde-cli-tools)
- libsForQt5.kdeplasma-addons (plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- libsForQt5.khotkeys (plasma5Packages.khotkeys)
- libsForQt5.khotkeys.bin (plasma5Packages.khotkeys.bin)
- libsForQt5.khotkeys.dev (plasma5Packages.khotkeys.dev)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit (plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.kwin (plasma5Packages.kwin)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kwin.dev (plasma5Packages.kwin.dev)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.plasma-bigscreen (plasma5Packages.plasma-bigscreen)
- libsForQt5.plasma-browser-integration (plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.plasma-disks.bin (plasma5Packages.plasma-disks.bin)
- libsForQt5.plasma-disks.dev (plasma5Packages.plasma-disks.dev)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- libsForQt5.plasma-remotecontrollers (plasma5Packages.plasma-remotecontrollers)
- libsForQt5.plasma-workspace (plasma5Packages.plasma-workspace)
- libsForQt5.plasma-workspace.dev (plasma5Packages.plasma-workspace.dev)
- libsForQt5.powerdevil (plasma5Packages.powerdevil)
- sierra-breeze-enhanced (libsForQt5.sierra-breeze-enhanced)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)
- libsForQt5.systemsettings.bin (plasma5Packages.systemsettings.bin)
- libsForQt5.systemsettings.dev (plasma5Packages.systemsettings.dev)
- libsForQt5.xdg-desktop-portal-kde (plasma5Packages.xdg-desktop-portal-kde)
- lightly-boehs
- lightly-qt
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- lomiri.qtmir.dev
- mate.mate-gsettings-overrides
- mate.mate-wayland-session
- matrix-gtk-theme
- mir
- mir.dev
- miriway
- mojave-gtk-theme
- monitor
- nightfox-gtk-theme
- nordic
- nordic.sddm
- nwg-panel
- nwg-panel.dist
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-a11y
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
- phoc
- phosh
- phosh-mobile-settings
- python311Packages.pywlroots
- python311Packages.pywlroots.dist
- python311Packages.qtile
- python311Packages.qtile.dist
- python312Packages.pywlroots
- python312Packages.pywlroots.dist
- python312Packages.qtile
- python312Packages.qtile.dist
- qogir-kde
- qtile
- river
- river.man
- rivercarro
- scenefx
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- tinywl
- utterly-nord-plasma
- vimix-gtk-themes
- wacomtablet
- waybar
- waybox
- wayfire
- wayfirePlugins.firedecor
- wayfirePlugins.focus-request
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wayfire-shadows
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.windecor
- wayfirePlugins.wwp-switcher
- weston
- whitesur-gtk-theme
- whitesur-kde
- wingpanel-indicator-ayatana
- wio
- wlprop
- wlroots (wlroots_0_17)
- wlroots.examples (wlroots_0_17.examples)
- wlroots_0_16
- wlroots_0_16.examples
- xdg-desktop-portal-hyprland
- xwayland
- xwayland-run
- xwayland-run.man

---

- `houdini` failed because i didn't have its src in my store
- `plasticity.src` fails because of a 404
- `python31?Packages.qtile-extras` has a flaky test. I was able to build it in my branch
