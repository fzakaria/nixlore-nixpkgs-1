From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Thu, 09 Jan 2025 23:37:13 +0000
Message-ID: <341086.c2581452350@nixpkgs.nixlore.dev>
In-Reply-To: <341086@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#issuecomment-2581452350
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 341086`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 68 packages failed to build:

- adapta-gtk-theme
- ags
- cinnamon-gsettings-overrides
- collision
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- file-roller
- gnome-bluetooth
- gnome-bluetooth.dev
- gnome-bluetooth.devdoc
- gnome-bluetooth.man
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-flashback
- gnome-panel-with-modules
- gnome-photos
- gnome-photos.installedTests
- gnome-power-manager
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-terminal
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- insync-nautilus
- localsearch
- matrix-gtk-theme
- mojave-gtk-theme
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- nemo-fileroller
- nemo-with-extensions
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.file-roller-contract
- pantheon.switchboard-plug-power
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-with-indicators
- papers
- papers.dev
- papers.devdoc
- phosh
- phosh-mobile-settings
- thermald
- thermald.devdoc
- tokyonight-gtk-theme
- vimix-gtk-themes
- waybar

  :white_check_mark: 85 packages built:

- ayatana-indicator-session
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-session
- budgie-session.debug
- budgie-session.man
- budgie-user-indicator-redux
- cinnamon-common
- cinnamon-control-center
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- clight
- eolie
- gnome-applets
- gnome-disk-utility
- gnome-settings-daemon
- gnome-settings-daemon43 (pantheon.gnome-settings-daemon)
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- mate.mate-applets
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-tweak
- mate.mate-tweak.dist
- mixxx
- monitor
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter43 (pantheon.mutter)
- mutter43.debug (pantheon.mutter.debug)
- mutter43.dev (pantheon.mutter.dev)
- mutter43.devdoc (pantheon.mutter.devdoc)
- mutter43.man (pantheon.mutter.man)
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-security-privacy
- pantheon.wingpanel
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- phoc
- power-profiles-daemon
- power-profiles-daemon.devdoc
- streamcontroller
- upower
- upower.dev
- upower.devdoc
- upower.installedTests
- wingpanel-indicator-ayatana
- xdg-desktop-portal-gtk
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-settings
- xfce.xfce4-settings.dev
- xfce.xfce4-weather-plugin

The failures are caused by this error: `Package 'polkit-gobject-1', required by 'upower-glib', not found` for `waybar`, `thermald` or `gnome-bluetooth`, others are transitively failing.
