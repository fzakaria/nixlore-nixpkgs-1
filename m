From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 16 Sep 2025 21:30:20 +0000
Message-ID: <398587.c3300415551@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3300415551
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm [running](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17770479617) another nixpkgs-review

This timed out on x86_64-linux after 6 hours... The other platforms were completed, so I'll try and reconstruct the report...

I'm also running the x86_64-linux review locally, so will try to edit this comment with results if/when I get them. It currently looks like:
```
[1/768/819 built (6 failed), 3137 copied (29976.5/29988.3 MiB), 5927.7 MiB DL] building dbus-test-runner-unstable-2019-10-02 (checkPhase): PASS: test-wait-output
```
_EDIT: this also stalled locally, and never made any progress beyond the above._

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398587`
Commit: [`57b5ae91c0452fd75c0f0d6d6b43b8c2332af8f4`](https://github.com/NixOS/nixpkgs/commit/57b5ae91c0452fd75c0f0d6d6b43b8c2332af8f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57b5ae91c0452fd75c0f0d6d6b43b8c2332af8f4..pull/398587/head))
Merge: [`69b515fca3aec0d87b87c9b969bfc4b27992b7fc`](https://github.com/NixOS/nixpkgs/commit/69b515fca3aec0d87b87c9b969bfc4b27992b7fc)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17770479617

---

### `x86_64-linux`
The job has exceeded the maximum execution time of 6h0m0s

---

### `aarch64-linux`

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

  :x: 24 packages failed to build:

- eloquent
- fractal
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- mir
- mir.dev
- miracle-wm
- miriway
- streamcontroller
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- wemeet
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-luminous
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xdg-desktop-portal.installedTests

  :white_check_mark: 521 packages built:

- CuboCore.coretoppings
- adapta-gtk-theme
- ags_1
- airgeddon
- appgate-sdp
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
- dwl
- dwl.man
- eduvpn-client
- eduvpn-client.dist
- eiciel
- eiciel.nautilusExtension
- file-roller
- firewalld
- firewalld-gui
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
- mir_2_15
- mir_2_15.dev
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
- power-profiles-daemon
- power-profiles-daemon.devdoc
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
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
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
- river-classic
- river-classic.man
- rivercarro
- rmenu
- rofi-network-manager
- rofi-vpn
- scenefx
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
- themechanger
- tinywl
- tokyonight-gtk-theme
- totem
- ubports-click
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
- xdg-desktop-portal-hyprland
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-systemload-plugin
- xfce.xfce4-weather-plugin
- xwayland
- xwayland-run
- xwayland-run.man
- xwayland-satellite

Error logs: `aarch64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[10/14] Compiling C++ object src/libhyprgrass.so.p/TouchVisualizer.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/TouchVisualizer.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/vx3br87whwm240cv48jlyy3xvfcpw0ip-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/wzp5wab6ckr6cca6p2nbbj69nbrs2nk0-glm-1.0.1/include -I/nix/store/rzadpc8cclc3mi2yjrijrr327a85saic-pixman-0.46.2/include/pixman-1 -I/nix/store/903229sjj042pwyw79k7whh1wcw3mhd3-libinput-1.29.0-dev/include -I/nix/store/4h4kcqihhh2s9xrxmphz0nj9w1rfqm4g-wayland-1.24.0-dev/include -I/nix/store/sal5nwarvrbwbsjsdhs7cc7samzz3jkx-libxkbcommon-1.11.0-dev/include -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include/libdrm -I/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include -I/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/protocols -I/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/TouchVisualizer.cpp.o -MF src/libhyprgrass.so.p/TouchVisualizer.cpp.o.d -o src/libhyprgrass.so.p/TouchVisualizer.cpp.o -c ../src/TouchVisualizer.cpp
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onRender()&#x27;:
../src/TouchVisualizer.cpp:57:37: error: no matching function for call to &#x27;CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;&amp;, Hyprutils::Math::CBox&amp;, float, int, bool)&#x27;
   57 |         g_pHyprOpenGL-&gt;renderTexture(this-&gt;texture, dmg, 1.f, 0, true);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp:57:37: note: there is 1 candidate
In file included from /nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from ../src/TouchVisualizer.cpp:2:
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;, const Hyprutils::Math::CBox&amp;, STextureRenderData)&#x27;
  220 |     void         renderTexture(SP&lt;CTexture&gt;, const CBox&amp;, STextureRenderData data);
      |                  ^~~~~~~~~~~~~
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate expects 3 arguments, 5 provided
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
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:13: note: candidate 1: &#x27;bool valid(const PHLWORKSPACE&amp;)&#x27;
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |             ^~~~~
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:39: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;const PHLWORKSPACE&amp;&#x27; {aka &#x27;const Hyprutils::Memory::CSharedPointer&lt;CWorkspace&gt;&amp;&#x27;}
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |                   ~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:13: note: candidate 2: &#x27;bool valid(PHLWINDOW)&#x27;
  455 | inline bool valid(PHLWINDOW w) {
      |             ^~~~~
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:29: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;PHLWINDOW&#x27; {aka &#x27;Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;&#x27;}
  455 | inline bool valid(PHLWINDOW w) {
      |                   ~~~~~~~~~~^
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:13: note: candidate 3: &#x27;bool valid(PHLWINDOWREF)&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |             ^~~~~
/nix/store/49fa0xaz6kc4aavcdbklp4rx0mvrjrxw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:32: note: no known conversion for argument 1 from &#x27;CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;CWeakPointer&lt;CWindow&gt;&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |                   ~~~~~~~~~~~~~^
ninja: build stopped: subcommand failed.</pre>

mir
<pre>      Start 81: mir_unit_tests_atomic-kms
78/84 Test #80: mir_unit_tests_gbm-kms ...........................................................................................................   Passed   23.42 sec
      Start 82: mir_unit_tests_eglstream-kms
79/84 Test #81: mir_unit_tests_atomic-kms ........................................................................................................   Passed    1.41 sec
      Start 83: mir_unit_tests_x11
80/84 Test #82: mir_unit_tests_eglstream-kms .....................................................................................................   Passed    0.62 sec
      Start 84: mir_unit_tests_virtual
81/84 Test #84: mir_unit_tests_virtual ...........................................................................................................   Passed    1.20 sec
82/84 Test #83: mir_unit_tests_x11 ...............................................................................................................   Passed    1.44 sec
83/84 Test #77: mir_unit_tests ...................................................................................................................   Passed  164.13 sec
84/84 Test  #4: wlcs .............................................................................................................................   Passed  259.32 sec

99% tests passed, 1 tests failed out of 84

Total Test time (real) = 259.35 sec

The following tests FAILED:
	 74 - miral-test-internal (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

xdg-desktop-portal
<pre>[26-27/27] 🌑 xdg-desktop-portal:integration / integration/usb                             11s
[26-27/27] 🌒 xdg-desktop-portal:integration / integration/settings                        19s
26/27 xdg-desktop-portal:integration / integration/settings                 OK             20.39s
[27/27] 🌓 xdg-desktop-portal:integration / integration/usb                                13s
[27/27] 🌔 xdg-desktop-portal:integration / integration/usb                                13s
[27/27] 🌕 xdg-desktop-portal:integration / integration/usb                                14s
[27/27] 🌖 xdg-desktop-portal:integration / integration/usb                                15s
[27/27] 🌗 xdg-desktop-portal:integration / integration/usb                                16s
27/27 xdg-desktop-portal:integration / integration/usb                      OK             17.87s

Summary of Failures:

10/27 xdg-desktop-portal:integration / integration/dynamiclauncher  FAIL            3.27s   exit status 1
19/27 xdg-desktop-portal:integration / integration/notification     FAIL           18.73s   exit status 1

Ok:                23
Fail:              2
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---

### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)

---

### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
