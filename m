From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.1.0 -> 10.2.4
Date: Mon, 14 Jul 2025 07:06:53 +0000
Message-ID: <398209.c3068087517@nixpkgs.nixlore.dev>
In-Reply-To: <398209@nixpkgs.nixlore.dev>
References: <398209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398209#issuecomment-3068087517
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398209`
Commit: `d4c403493742e8d4a16bea691411b326d2e8b435`

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools
- networkmanager_strongswan
- streamcontroller

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 73 packages failed to build:

- CuboCore.coretoppings
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- deepin.dde-grand-search
- deepin.dde-gsettings-schemas
- deepin.dde-network-core
- firewalld
- firewalld-gui
- fractal
- libayatana-common
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- lomiri.gmenuharness
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-thumbnailer.dev
- lomiri.lomiri-thumbnailer.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.morph-browser
- lomiri.morph-browser.doc
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- mir
- mir.dev
- mir_2_15
- mir_2_15.dev
- miracle-wm
- miriway
- networkmanager-iodine
- networkmanager-l2tp
- pantheon.elementary-greeter
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- strongswanNM
- themechanger
- ubports-click

  :white_check_mark: 534 packages built:

- adapta-gtk-theme
- ags_1
- airgeddon
- appgate-sdp
- astal.network
- autosuspend
- autosuspend.dist
- ayatana-indicator-messages
- ayatana-indicator-messages.dev
- ayatana-indicator-messages.devdoc
- better-control
- blueman
- bottles
- bottles-unwrapped
- breath-theme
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
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cage
- cagebreak
- cambalache
- casilda
- casilda.dev
- cinnamon-control-center
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- claws-mail
- claws-mail.dev
- clight
- cobang
- code-nautilus
- collision
- colloid-kde
- colloid-kde.sddm
- dbmonster
- dbus-test-runner
- deepin.dde-daemon
- deepin.dde-file-manager
- deepin.dde-launchpad
- deepin.dde-session-ui
- deepin.dde-shell
- deepin.dde-tray-loader
- deepin.deepin-system-monitor
- deltatouch
- deskflow
- dhcpcd
- dwl
- dwl.man
- eduvpn-client
- eduvpn-client.dist
- eiciel
- eiciel.nautilusExtension
- eloquent
- file-roller
- fprintd-tod
- fprintd-tod.devdoc
- gamescope
- gdm
- gdm.debug
- gdm.dev
- gnome-applets
- gnome-bluetooth
- gnome-bluetooth.dev
- gnome-bluetooth.devdoc
- gnome-bluetooth.man
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-initial-setup
- gnome-network-displays
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-power-manager
- gnome-remote-desktop
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-settings-daemon
- gnome-settings-daemon46 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-terminal
- gnome-tweaks
- gnome-usage
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- graphite-kde-theme
- grimblast
- haskellPackages.gi-nm
- haskellPackages.gi-nm.doc
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprshade
- hyprshade.dist
- hyprshot
- ifwifi
- input-leap
- jami
- kaffeine
- kde-rounded-corners
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kongress
- kdePackages.kongress.debug
- kdePackages.kongress.dev
- kdePackages.kongress.devtools
- kdePackages.kosmindoormap
- kdePackages.kosmindoormap.debug
- kdePackages.kosmindoormap.dev
- kdePackages.kosmindoormap.devtools
- kdePackages.kpublictransport
- kdePackages.kpublictransport.debug
- kdePackages.kpublictransport.dev
- kdePackages.kpublictransport.devtools
- kdePackages.krohnkite
- kdePackages.ksystemstats
- kdePackages.ksystemstats.debug
- kdePackages.ksystemstats.dev
- kdePackages.ksystemstats.devtools
- kdePackages.ktrip
- kdePackages.ktrip.debug
- kdePackages.ktrip.dev
- kdePackages.ktrip.devtools
- kdePackages.kup
- kdePackages.kup.debug
- kdePackages.kup.dev
- kdePackages.kup.devtools
- kdePackages.kwin
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.networkmanager-qt
- kdePackages.networkmanager-qt.debug
- kdePackages.networkmanager-qt.dev
- kdePackages.networkmanager-qt.devtools
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-nm
- kdePackages.plasma-nm.debug
- kdePackages.plasma-nm.dev
- kdePackages.plasma-nm.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-sdk
- kdePackages.plasma-sdk.debug
- kdePackages.plasma-sdk.dev
- kdePackages.plasma-sdk.devtools
- kdePackages.plasma-vault
- kdePackages.plasma-vault.debug
- kdePackages.plasma-vault.dev
- kdePackages.plasma-vault.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma5support
- kdePackages.plasma5support.debug
- kdePackages.plasma5support.dev
- kdePackages.plasma5support.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.qrca
- kdePackages.qrca.debug
- kdePackages.qrca.dev
- kdePackages.qrca.devtools
- kdePackages.qwlroots (qt6Packages.qwlroots)
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.wacomtablet
- kdePackages.wacomtablet.debug
- kdePackages.wacomtablet.dev
- kdePackages.wacomtablet.devtools
- kdePackages.waylib (qt6Packages.waylib)
- kdePackages.waylib.dev (qt6Packages.waylib.dev)
- kmplayer
- kmymoney
- labwc
- labwc.doc
- labwc.man
- latte-dock
- layan-kde
- libei
- libnma
- libnma-gtk4
- libnma-gtk4.dev
- libnma-gtk4.devdoc
- libnma.dev
- libnma.devdoc
- libqtdbusmock
- libqtdbustest
- libsForQt5.accounts-qml-module (plasma5Packages.accounts-qml-module)
- libsForQt5.accounts-qml-module.doc (plasma5Packages.accounts-qml-module.doc)
- libsForQt5.alkimia (plasma5Packages.alkimia)
- libsForQt5.applet-window-appmenu (plasma5Packages.applet-window-appmenu)
- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.kasts (plasma5Packages.kasts)
- libsForQt5.kde-cli-tools (plasma5Packages.kde-cli-tools)
- libsForQt5.kdelibs4support (plasma5Packages.kdelibs4support)
- libsForQt5.kdelibs4support.dev (plasma5Packages.kdelibs4support.dev)
- libsForQt5.kdeplasma-addons (plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- libsForQt5.kget (plasma5Packages.kget)
- libsForQt5.khotkeys (plasma5Packages.khotkeys)
- libsForQt5.khotkeys.bin (plasma5Packages.khotkeys.bin)
- libsForQt5.khotkeys.dev (plasma5Packages.khotkeys.dev)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit (plasma5Packages.kmenuedit)
- libsForQt5.kosmindoormap (plasma5Packages.kosmindoormap)
- libsForQt5.kosmindoormap.dev (plasma5Packages.kosmindoormap.dev)
- libsForQt5.kpublictransport (plasma5Packages.kpublictransport)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.krunner-symbols (plasma5Packages.krunner-symbols)
- libsForQt5.ksystemstats (plasma5Packages.ksystemstats)
- libsForQt5.ktrip (plasma5Packages.ktrip)
- libsForQt5.kwin (plasma5Packages.kwin)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kwin.dev (plasma5Packages.kwin.dev)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.networkmanager-qt (plasma5Packages.networkmanager-qt)
- libsForQt5.networkmanager-qt.dev (plasma5Packages.networkmanager-qt.dev)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.plasma-bigscreen (plasma5Packages.plasma-bigscreen)
- libsForQt5.plasma-browser-integration (plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.plasma-disks.bin (plasma5Packages.plasma-disks.bin)
- libsForQt5.plasma-disks.dev (plasma5Packages.plasma-disks.dev)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- libsForQt5.plasma-nm (plasma5Packages.plasma-nm)
- libsForQt5.plasma-remotecontrollers (plasma5Packages.plasma-remotecontrollers)
- libsForQt5.plasma-settings (plasma5Packages.plasma-settings)
- libsForQt5.plasma-systemmonitor (plasma5Packages.plasma-systemmonitor)
- libsForQt5.plasma-vault (plasma5Packages.plasma-vault)
- libsForQt5.plasma-workspace (plasma5Packages.plasma-workspace)
- libsForQt5.plasma-workspace.dev (plasma5Packages.plasma-workspace.dev)
- libsForQt5.powerdevil (plasma5Packages.powerdevil)
- libsForQt5.qtcurve (plasma5Packages.qtcurve)
- sierra-breeze-enhanced (libsForQt5.sierra-breeze-enhanced)
- soundkonverter (libsForQt5.soundkonverter)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)
- libsForQt5.systemsettings.bin (plasma5Packages.systemsettings.bin)
- libsForQt5.systemsettings.dev (plasma5Packages.systemsettings.dev)
- libsForQt5.umbrello (plasma5Packages.umbrello)
- libsForQt5.xdg-desktop-portal-kde (plasma5Packages.xdg-desktop-portal-kde)
- lightly-boehs
- lightly-qt
- linux-router
- linux-router-without-wifi
- linux-wifi-hotspot
- localsearch
- lomiri.lomiri-action-api
- lomiri.lomiri-action-api.dev
- lomiri.lomiri-action-api.doc
- lomiri.lomiri-api
- lomiri.lomiri-api.dev
- lomiri.lomiri-api.doc
- lomiri.lomiri-calculator-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-download-manager.dev
- lomiri.lomiri-download-manager.doc
- lomiri.lomiri-history-service
- lomiri.lomiri-history-service.dev
- lomiri.lomiri-notifications
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.u1db-qt
- lomiri.u1db-qt.dev
- lomiri.u1db-qt.doc
- lomiri.u1db-qt.examples
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- marble-shell-theme
- mate.mate-applets
- mate.mate-gsettings-overrides
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-wayland-session
- matrix-gtk-theme
- mixxx
- mojave-gtk-theme
- monitor
- muffin
- muffin.dev
- muffin.man
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
- muvm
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
- networkmanager
- networkmanager-fortisslvpn
- networkmanager-openconnect
- networkmanager-openvpn
- networkmanager-sstp
- networkmanager-vpnc
- networkmanager.dev
- networkmanager.devdoc
- networkmanager.doc
- networkmanager.man
- networkmanager_dmenu
- networkmanagerapplet
- networkmanagerapplet.man
- nm-tray
- nordic
- nordic.sddm
- nwg-panel
- nwg-panel.dist
- pantheon-tweaks
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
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
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- papers
- papers.dev
- papers.devdoc
- phoc
- phosh
- phosh-mobile-settings
- pipework
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- power-profiles-daemon
- power-profiles-daemon.devdoc
- protonvpn-cli
- protonvpn-cli.dist
- protonvpn-gui
- protonvpn-gui.dist
- python312Packages.proton-vpn-network-manager
- python312Packages.proton-vpn-network-manager.dist
- python312Packages.protonvpn-nm-lib
- python312Packages.protonvpn-nm-lib.dist
- python312Packages.python-dbusmock
- python312Packages.python-dbusmock.dist
- python312Packages.pywlroots
- python312Packages.pywlroots.dist
- python312Packages.qtile
- python312Packages.qtile-bonsai
- python312Packages.qtile-bonsai.dist
- python312Packages.qtile.dist
- python313Packages.proton-vpn-network-manager
- python313Packages.proton-vpn-network-manager.dist
- python313Packages.protonvpn-nm-lib
- python313Packages.protonvpn-nm-lib.dist
- python313Packages.python-dbusmock
- python313Packages.python-dbusmock.dist
- python313Packages.pywlroots
- python313Packages.pywlroots.dist
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- qmenumodel
- qmenumodel.dev
- river
- river.man
- rivercarro
- rmenu
- rofi-network-manager
- rofi-vpn
- scenefx
- semantik
- sublime-music
- sublime-music.dist
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- systemdgenie
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- tinywl
- tokyonight-gtk-theme
- upower
- upower.dev
- upower.devdoc
- upower.installedTests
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
- waywall
- wemeet
- weston
- wifi-qr
- wifi-qr.man
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- wio
- wlprop
- wlroots_0_17
- wlroots_0_17.examples
- wlroots_0_18
- wlroots_0_18.examples
- wlroots_0_19
- wlroots_0_19.examples
- x11docker
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-hyprland
- xdg-desktop-portal-luminous
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xdg-desktop-portal.installedTests
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-systemload-plugin
- xfce.xfce4-weather-plugin
- xwayland
- xwayland-run
- xwayland-run.man
- xwayland-satellite

---

Error logs: `aarch64-linux`

deepin.dde-grand-search
<pre>                 from /nix/store/gcx5z2dsb35xcw7f9c7jg0mlwyb45hch-qtbase-5.15.17-dev/include/QtCore/QtCore:70:
/nix/store/gcx5z2dsb35xcw7f9c7jg0mlwyb45hch-qtbase-5.15.17-dev/include/QtCore/qfileinfo.h:139:15: note: declared here
  139 |     QDateTime created() const;
      |               ^~~~~~~
/build/source/src/grand-search/utils/utils.cpp: In static member function 'static void GrandSearch::Utils::packageBestMatch(GrandSearch::MatchedItemMap&, int)':
/build/source/src/grand-search/utils/utils.cpp:489:15: warning: 'void QTime::start()' is deprecated: Use QElapsedTimer instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  489 |     time.start();
      |     ~~~~~~~~~~^~
/nix/store/gcx5z2dsb35xcw7f9c7jg0mlwyb45hch-qtbase-5.15.17-dev/include/QtCore/qdatetime.h:235:55: note: declared here
  235 |     QT_DEPRECATED_X("Use QElapsedTimer instead") void start();
      |                                                       ^~~~~
/build/source/src/grand-search/utils/utils.cpp:573:105: warning: 'int QTime::elapsed() const' is deprecated: Use QElapsedTimer instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  573 |     qDebug() << "find best match count:" << bestList.count() << QString(".cost [%1]ms").arg(time.elapsed());
      |                                                                                             ~~~~~~~~~~~~^~
/nix/store/gcx5z2dsb35xcw7f9c7jg0mlwyb45hch-qtbase-5.15.17-dev/include/QtCore/qdatetime.h:237:54: note: declared here
  237 |     QT_DEPRECATED_X("Use QElapsedTimer instead") int elapsed() const;
      |                                                      ^~~~~~~
[ 90%] Linking CXX executable dde-grand-search
[ 90%] Built target dde-grand-search
make: *** [Makefile:136: all] Error 2</pre>

firewalld
<pre>autoreconf: configure.ac: not using Libtool
autoreconf: running: intltoolize --force
You should update your 'aclocal.m4' by running aclocal.
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf --force
configure.ac:48: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:48: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
m4/jh_path_xml_catalog.m4:5: JH_PATH_XML_CATALOG is expanded from...
m4/jh_path_xml_catalog.m4:39: JH_CHECK_XML_CATALOG is expanded from...
aclocal.m4:498: AM_COND_IF is expanded from...
configure.ac:48: the top level
configure.ac:155: warning: AM_NLS is m4_require'd but not m4_defun'd
m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
configure.ac:155: the top level
configure.ac:156: error: possibly undefined macro: AM_PO_SUBDIRS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure:4652: error: possibly undefined macro: AM_NLS
autoreconf: error: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

fractal
<pre>   Compiling pango v0.20.9
   Compiling gdk-pixbuf v0.20.9
   Compiling gstreamer-pbutils v0.23.5
   Compiling gstreamer-play v0.23.5
   Compiling gdk4 v0.9.6
   Compiling ruma v0.12.2
   Compiling matrix-sdk-crypto v0.11.1
   Compiling gsk4 v0.9.6
   Compiling glycin v2.1.1
   Compiling gtk4 v0.9.6
   Compiling matrix-sdk-base v0.11.0
   Compiling matrix-sdk-sqlite v0.11.0
   Compiling libadwaita v0.7.2
   Compiling sourceview5 v0.9.1
   Compiling libshumate v0.6.0
   Compiling aperture v0.9.2
   Compiling matrix-sdk-ui v0.11.0
   Compiling fractal v11.2.0 (/build/source)
Read from remote host aarch64-build-box.nix-community.org: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

libsForQt5.kdev-python
<pre>/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13/pyconfig.h:24:9: warning: "ALIGNOF_MAX_ALIGN_T" redefined
   24 | #define ALIGNOF_MAX_ALIGN_T 16
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13/pyport.h:602:12: note: this is the location of the previous definition
  602 | #   define ALIGNOF_MAX_ALIGN_T _Alignof(long double)
      |            ^~~~~~~~~~~~~~~~~~~
/build/kdev-python-23.08.5/parser/astbuilder.cpp: In member function 'Python::CodeAst::Ptr Python::AstBuilder::parse(const QUrl&, QString&)':
/build/kdev-python-23.08.5/parser/astbuilder.cpp:96:5: warning: 'Py_NoSiteFlag' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   96 |     Py_NoSiteFlag = 1;
      |     ^~~~~~~~~~~~~
In file included from /nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13/Python.h:76,
                 from /build/kdev-python-23.08.5/parser/python_header.h:21:
/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/include/python3.13/cpython/pydebug.h:14:37: note: declared here
   14 | Py_DEPRECATED(3.12) PyAPI_DATA(int) Py_NoSiteFlag;
      |                                     ^~~~~~~~~~~~~
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:169: parser/CMakeFiles/kdevpythonparser.dir/astbuilder.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:183: parser/CMakeFiles/kdevpythonparser.dir/asttransformer.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:732: parser/CMakeFiles/kdevpythonparser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

lomiri.gmenuharness
<pre>build flags: -j20 SHELL=/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash
[  6%] Building CXX object tests/utils/CMakeFiles/test-main.dir/TestMain.cpp.o
[ 12%] Building CXX object src/CMakeFiles/gmenuharness.dir/MatchUtils.cpp.o
[ 18%] Building CXX object src/CMakeFiles/gmenuharness.dir/MenuMatcher.cpp.o
[ 25%] Building CXX object src/CMakeFiles/gmenuharness.dir/MenuItemMatcher.cpp.o
[ 31%] Building CXX object src/CMakeFiles/gmenuharness.dir/MatchResult.cpp.o
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-message.h:57,
                 from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-assertion-result.h:46,
                 from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:63,
                 from /build/source/tests/utils/TestMain.cpp:21:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/internal/gtest-port.h:273:2: error: #error C++ versions less than C++17 are not supported.
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
make[2]: *** [tests/utils/CMakeFiles/test-main.dir/build.make:79: tests/utils/CMakeFiles/test-main.dir/TestMain.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:423: tests/utils/CMakeFiles/test-main.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 37%] Linking CXX shared library libgmenuharness.so
[ 37%] Built target gmenuharness
make: *** [Makefile:146: all] Error 2</pre>

mir
<pre>[ 84%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_broadcasting_session_event_sink.cpp.o
[ 84%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_session_manager.cpp.o
[ 84%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_the_session_container_implementation.cpp.o
[ 84%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_mediating_display_changer.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_prompt_session_container.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_prompt_session_manager.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_prompt_session_impl.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_abstract_shell.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_surface.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_surface_impl.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_basic_surface.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_surface_stack.cpp.o
[ 85%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_scene_change_notification.cpp.o
[ 86%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_rendering_tracker.cpp.o
[ 86%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_timeout_application_not_responding_detector.cpp.o
cc1plus: all warnings being treated as errors
make[2]: *** [tests/unit-tests/CMakeFiles/mir_unit_tests.dir/build.make:1101: tests/unit-tests/CMakeFiles/mir_unit_tests.dir/input/test_default_input_device_hub.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:6999: tests/unit-tests/CMakeFiles/mir_unit_tests.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

mir_2_15
<pre>[ 95%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_session_manager.cpp.o
[ 95%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_the_session_container_implementation.cpp.o
[ 95%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_mediating_display_changer.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_prompt_session_container.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_prompt_session_manager.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_prompt_session_impl.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_abstract_shell.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_surface.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_surface_impl.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_basic_surface.cpp.o
[ 96%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_surface_stack.cpp.o
[ 97%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_scene_change_notification.cpp.o
[ 97%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_rendering_tracker.cpp.o
[ 97%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_timeout_application_not_responding_detector.cpp.o
cc1plus: all warnings being treated as errors
[ 97%] Building CXX object tests/unit-tests/CMakeFiles/mir_unit_tests.dir/scene/test_basic_clipboard.cpp.o
make[2]: *** [tests/unit-tests/CMakeFiles/mir_unit_tests.dir/build.make:1115: tests/unit-tests/CMakeFiles/mir_unit_tests.dir/input/test_default_input_device_hub.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:6380: tests/unit-tests/CMakeFiles/mir_unit_tests.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

networkmanager-iodine
<pre>configure.ac:53: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:172: GLIB_WITH_NLS is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:53: the top level
configure.ac:53: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
configure.ac:53: You should run autoupdate.
./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
aclocal.m4:172: GLIB_WITH_NLS is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:53: the top level
configure:13822: error: possibly undefined macro: AM_NLS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

python312Packages.qtile-extras
<pre>  /build/source/test/widget/test_mpris2.py:65: PytestCollectionWarning: cannot collect test class 'TestPlayerControls' because it has a __init__ constructor (from: test/widget/test_mpris2.py)
    class TestPlayerControls(ServiceInterface):

test/widget/test_analogueclock.py: 2 warnings
test/widget/test_animated_image.py: 5 warnings
test/widget/test_brightness_control.py: 3 warnings
test/widget/test_currentlayouticon.py: 1 warning
test/widget/test_githubnotifications.py: 7 warnings
test/widget/test_groupbox2.py: 7 warnings
test/widget/test_image.py: 1 warning
test/widget/test_init_configure.py: 17 warnings
test/widget/test_syncthing.py: 10 warnings
test/widget/test_tooltip.py: 5 warnings
  /nix/store/0psncrl7sy6gsbzcwcxi19nhm987xk1w-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=503) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/widget/test_syncthing.py::test_syncthing_not_syncing[1-x11-syncthing_manager0-0-False] - AssertionError: Error launching qtile, traceback:
= 316 passed, 1 skipped, 80 deselected, 2 xfailed, 60 warnings, 1 error in 137.41s (0:02:17) =</pre>

strongswanNM
<pre>autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4/config
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4/config'.
libtoolize: copying file 'm4/config/libtool.m4'
libtoolize: copying file 'm4/config/ltoptions.m4'
libtoolize: copying file 'm4/config/ltsugar.m4'
libtoolize: copying file 'm4/config/ltversion.m4'
libtoolize: copying file 'm4/config/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4/config
autoreconf: running: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf --force
configure.ac:379: error: possibly undefined macro: AC_LIB_PREFIX
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>
