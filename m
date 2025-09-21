From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 21 Sep 2025 19:55:26 +0000
Message-ID: <398587.c3316227282@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3316227282
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398587 --checkout commit`
Commit: `725203d194c0e90c3b476b25d4e7eaa0bf5f35de`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- deltatouch
- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools
- lomiri.morph-browser
- lomiri.morph-browser.doc
- semantik

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- tests.devShellTools.nixos

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 568 packages built:

- CuboCore.coretoppings
- adapta-gtk-theme
- ags_1
- airgeddon
- appgate-sdp
- arma3-unix-launcher
- astal.network
- autosuspend
- autosuspend.dist
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-messages
- ayatana-indicator-messages.dev
- ayatana-indicator-messages.devdoc
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- better-control
- blueman
- bottles
- bottles-unwrapped
- bs-manager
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
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- claws-mail
- claws-mail.dev
- clight
- cobang
- code-nautilus
- collision
- dbmonster
- dbus-test-runner
- deskflow
- dropbox-cli
- dropbox-cli.nautilusExtension
- dwl
- dwl.man
- easyroam-connect-desktop
- eduvpn-client
- eduvpn-client.dist
- eiciel
- eiciel.nautilusExtension
- eloquent
- file-roller
- firewalld
- firewalld-gui
- fprintd-tod
- fprintd-tod.devdoc
- fractal
- game-rs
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
- gnome-music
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
- grilo-plugins
- grimblast
- haskellPackages.gi-nm
- haskellPackages.gi-nm.doc
- hdrop
- heroic
- heroic-unwrapped
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- ifwifi
- input-leap
- insync-nautilus
- itch
- jami
- kaffeine
- kde-rounded-corners
- kdePackages.dynamic-workspaces
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.koi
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
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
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
- kodiPackages.steam-launcher
- labwc
- labwc.doc
- labwc.man
- libayatana-common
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
- libsForQt5.kdelibs4support (plasma5Packages.kdelibs4support)
- libsForQt5.kdelibs4support.dev (plasma5Packages.kdelibs4support.dev)
- libsForQt5.qtcurve (plasma5Packages.qtcurve)
- linux-router
- linux-router-without-wifi
- linux-wifi-hotspot
- localsearch
- lomiri.gmenuharness
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-action-api
- lomiri.lomiri-action-api.dev
- lomiri.lomiri-action-api.doc
- lomiri.lomiri-api
- lomiri.lomiri-api.dev
- lomiri.lomiri-api.doc
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-download-manager.dev
- lomiri.lomiri-download-manager.doc
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-history-service
- lomiri.lomiri-history-service.dev
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-notifications
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-thumbnailer.dev
- lomiri.lomiri-thumbnailer.doc
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- lomiri.u1db-qt
- lomiri.u1db-qt.dev
- lomiri.u1db-qt.doc
- lomiri.u1db-qt.examples
- lutris
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- marble-shell-theme
- mate.mate-applets
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-tweak
- mate.mate-tweak.dist
- matrix-gtk-theme
- minigalaxy
- minigalaxy.dist
- mir
- mir.dev
- mir_2_15
- mir_2_15.dev
- miracle-wm
- miriway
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
- nero-umu
- networkmanager
- networkmanager-fortisslvpn
- networkmanager-iodine
- networkmanager-l2tp
- networkmanager-openconnect
- networkmanager-openvpn
- networkmanager-sstp
- networkmanager-strongswan
- networkmanager-vpnc
- networkmanager.dev
- networkmanager.devdoc
- networkmanager.doc
- networkmanager.man
- networkmanager_dmenu
- networkmanagerapplet
- networkmanagerapplet.man
- nmgui
- nordic
- nordic.sddm
- nwg-panel
- nwg-panel.dist
- opengamepadui
- pantheon-tweaks
- pantheon.elementary-greeter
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
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- playonlinux
- power-profiles-daemon
- power-profiles-daemon.devdoc
- protontricks
- protontricks.dist
- protonvpn-cli
- protonvpn-cli.dist
- protonvpn-gui
- protonvpn-gui.dist
- python312Packages.nmcli
- python312Packages.nmcli.dist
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
- python313Packages.nmcli
- python313Packages.nmcli.dist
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
- rimsort
- river-classic
- river-classic.man
- rivercarro
- rmenu
- rofi-network-manager
- rofi-vpn
- scenefx
- steam
- steam-run
- steam-run-free
- steam-tui
- steamcmd
- streamcontroller
- strongswanNM
- sublime-music
- sublime-music.dist
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- systemdgenie
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- themechanger
- thermald
- thermald.devdoc
- tinywl
- tokyonight-gtk-theme
- totem
- ubports-click
- umu-launcher
- upower
- upower.dev
- upower.devdoc
- upower.installedTests
- utterly-nord-plasma
- vimix-gtk-themes
- wayback-x11
- waybar
- waybox
- wayfire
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
- xivlauncher
- xwayland
- xwayland-run
- xwayland-run.man
- xwayland-satellite

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/GestureManager.cpp:364:34: error: &#x27;class CInputManager&#x27; has no member named &#x27;endWorkspaceSwipe&#x27;
  364 |                 g_pInputManager-&gt;endWorkspaceSwipe();
      |                                  ^~~~~~~~~~~~~~~~~
../src/GestureManager.cpp: In member function &#x27;bool GestureManager::handleWorkspaceSwipe(GestureDirection)&#x27;:
../src/GestureManager.cpp:383:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;beginWorkspaceSwipe&#x27;
  383 |         g_pInputManager-&gt;beginWorkspaceSwipe();
      |                          ^~~~~~~~~~~~~~~~~~~
../src/GestureManager.cpp: In member function &#x27;void GestureManager::updateWorkspaceSwipe()&#x27;:
../src/GestureManager.cpp:392:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;m_activeSwipe&#x27;
  392 |         g_pInputManager-&gt;m_activeSwipe.pWorkspaceBegin-&gt;m_renderOffset-&gt;getConfig()-&gt;pValues-&gt;internalStyle ==
      |                          ^~~~~~~~~~~~~
../src/GestureManager.cpp:394:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;m_activeSwipe&#x27;
  394 |         g_pInputManager-&gt;m_activeSwipe.pWorkspaceBegin-&gt;m_renderOffset-&gt;getConfig()
      |                          ^~~~~~~~~~~~~
../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
[12/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>../src/main.cpp:460:23: note: there are 3 candidates
/nix/store/i5bryj0slwjp07hrrcg02q9dwlamjifq-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:13: note: candidate 1: &#x27;bool valid(const PHLWORKSPACE&amp;)&#x27;
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |             ^~~~~
/nix/store/i5bryj0slwjp07hrrcg02q9dwlamjifq-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:39: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;const PHLWORKSPACE&amp;&#x27; {aka &#x27;const Hyprutils::Memory::CSharedPointer&lt;CWorkspace&gt;&amp;&#x27;}
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |                   ~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/i5bryj0slwjp07hrrcg02q9dwlamjifq-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:13: note: candidate 2: &#x27;bool valid(PHLWINDOW)&#x27;
  455 | inline bool valid(PHLWINDOW w) {
      |             ^~~~~
/nix/store/i5bryj0slwjp07hrrcg02q9dwlamjifq-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:29: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;PHLWINDOW&#x27; {aka &#x27;Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;&#x27;}
  455 | inline bool valid(PHLWINDOW w) {
      |                   ~~~~~~~~~~^
/nix/store/i5bryj0slwjp07hrrcg02q9dwlamjifq-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:13: note: candidate 3: &#x27;bool valid(PHLWINDOWREF)&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |             ^~~~~
/nix/store/i5bryj0slwjp07hrrcg02q9dwlamjifq-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:32: note: no known conversion for argument 1 from &#x27;CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;CWeakPointer&lt;CWindow&gt;&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |                   ~~~~~~~~~~~~~^
ninja: build stopped: subcommand failed.</pre>

python312Packages.qtile-extras
<pre>test/widget/test_livefootballscores.py: 5 warnings
test/widget/test_network.py: 1 warning
test/widget/test_pong.py: 1 warning
test/widget/test_popup_mixin.py: 1 warning
test/widget/test_scriptexit.py: 1 warning
test/widget/test_snake.py: 1 warning
test/widget/test_snapcast.py: 5 warnings
test/widget/test_syncthing.py: 10 warnings
test/widget/test_tetris.py: 1 warning
test/widget/test_tooltip.py: 11 warnings
test/widget/test_tvhwidget.py: 3 warnings
test/widget/test_unitstatus.py: 1 warning
test/widget/test_wordclock.py: 7 warnings
  /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=504) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_currentlayouticon.py::test_currentlayouticon_missing_icon[1-x11-layout_list0] - assert []
= 1 failed, 348 passed, 1 skipped, 80 deselected, 2 xfailed, 131 warnings, 2 rerun in 224.51s (0:03:44) =</pre>

tests.devShellTools.nixos
<pre>docker # Adding manifests...
docker # Done.
docker # [  907.923652] dockerd[870]: time=&quot;2025-09-21T19:41:26.265095184Z&quot; level=info msg=&quot;Layer sha256:ceaac85cb0837ebe01ba634c9d6a06f9f876e012b3ea61535336d56937edeec2 cleaned up&quot;
docker # [  908.030300] dockerd[870]: time=&quot;2025-09-21T19:41:26.372289813Z&quot; level=info msg=&quot;Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8be02f8694a3d1c35a213c96abd1e94 cleaned up&quot;
docker # [  908.074595] dockerd[870]: time=&quot;2025-09-21T19:41:26.416611089Z&quot; level=info msg=&quot;Layer sha256:8dae808e589e787d98ff31a8f224aeb465ffb8461b062f9de79d930abb308b47 cleaned up&quot;
docker # [  908.135785] dockerd[870]: time=&quot;2025-09-21T19:41:26.477859655Z&quot; level=info msg=&quot;Layer sha256:2a44d47985b76bb6efb11a4b858967cefff20e246cae5b06d5b7eca11e78fe30 cleaned up&quot;
docker # [  908.159768] dockerd[870]: time=&quot;2025-09-21T19:41:26.500538236Z&quot; level=info msg=&quot;Layer sha256:2806b059b19eda00ba02bbe284c246777808c6865a8fb4811943238fb9372d30 cleaned up&quot;
docker # write /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
