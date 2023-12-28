From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] gnome.gdm, upower: Simplify DESTDIR hack
Date: Thu, 28 Dec 2023 17:31:46 +0000
Message-ID: <276735.c1871366695@nixpkgs.nixlore.dev>
In-Reply-To: <276735@nixpkgs.nixlore.dev>
References: <276735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276735#issuecomment-1871366695
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 276735` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gnomeExtensions.easyScreenCast
- xmonad_log_applet

  138 packages built:

- adapta-gtk-theme
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-desktop
- budgie.budgie-desktop-with-plugins
- budgie.budgie-gsettings-overrides
- budgie.magpie
- budgie.magpie.debug
- budgie.magpie.dev
- budgie.magpie.devdoc
- budgiePlugins.budgie-analogue-clock-applet
- budgiePlugins.budgie-user-indicator-redux
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- cinnamon.cinnamon-settings-daemon.dev
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- clight
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- eolie
- gnome-browser-connector
- gnome-photos
- gnome-photos.installedTests
- gnome.file-roller
- gnome.gdm
- gnome.gdm.debug
- gnome.gdm.dev
- gnome.gnome-applets
- gnome.gnome-bluetooth
- gnome.gnome-bluetooth.dev
- gnome.gnome-bluetooth.devdoc
- gnome.gnome-bluetooth.man
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-disk-utility
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-panel
- gnome.gnome-panel-with-modules
- gnome.gnome-panel.dev
- gnome.gnome-panel.man
- gnome.gnome-power-manager
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-settings-daemon
- gnome.gnome-settings-daemon43 (pantheon.gnome-settings-daemon)
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-terminal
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
- gnome.nautilus
- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- gnome.nautilus.dev
- gnome.nautilus.devdoc
- gnome.nixos-gsettings-overrides
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnomeExtensions.system-monitor
- mate.mate-applets
- mate.mate-power-manager
- mate.mate-tweak
- mate.mate-tweak.dist
- mixxx
- mojave-gtk-theme
- monitor
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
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
- power-profiles-daemon
- power-profiles-daemon.devdoc
- thermald
- thermald.devdoc
- tracker-miners
- upower
- upower.dev
- upower.devdoc
- upower.installedTests
- vimix-gtk-themes
- waybar
- whitesur-gtk-theme
- wingpanel-indicator-ayatana
- xdg-desktop-portal-gtk
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-settings
- xfce.xfce4-settings.dev
- xfce.xfce4-weather-plugin
