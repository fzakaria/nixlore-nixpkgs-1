From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Sat, 05 Jul 2025 16:02:21 +0000
Message-ID: <388787.c3039246690@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#issuecomment-3039246690
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388787`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16088766328

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- chatty

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 193 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- astal.cava
- astal.mpris
- ayatana-indicator-datetime
- blivet-gui
- blivet-gui.dist
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cava
- cavalcade
- cavalcade.dist
- cavalier
- cheese
- cheese.devdoc
- cheese.man
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- deepin.dde-control-center
- deepin.dde-control-center.dev
- deepin.dde-device-formatter
- deepin.dde-file-manager
- deepin.dde-gsettings-schemas
- deepin.dde-network-core
- deepin.dde-session-shell
- deepin.dde-session-shell.dev
- deepin.deepin-anything
- deepin.deepin-compressor
- deepin.deepin-pw-check
- deepin.udisks2-qt5
- deepin.util-dfm
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolutionWithPlugins
- exaile
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-recipes
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprpanel
- iniparser
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libcava
- libgdata
- libgdata.dev
- libgdata.installedTests
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-settings-daemon-wrapped
- mate.mate-utils
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- monitor
- mpd-notification
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- netatalk
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- plasticity
- python312Packages.blivet
- python312Packages.blivet.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- spaceFM
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks (udisks2)
- udisks.dev (udisks2.dev)
- udisks.devdoc (udisks2.devdoc)
- udisks.man (udisks2.man)
- unity-test
- unity-test.dev
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- waybar

---

Error logs: `x86_64-linux`

calls
<pre>[460/475] Linking target plugins/provider/tests/sip
[461/475] Linking target plugins/provider/tests/srtp
[462/475] Linking target plugins/provider/tests/sdp-crypto
[463/475] Linking target tests/emergency-call-types
[464/475] Linking target tests/util
[465/475] Linking target tests/services/calls-dbus-server
[466/475] Linking target tests/manager
[467/475] Linking target tests/plugins
[468/475] Linking target tests/settings
[469/475] Linking target tests/ui-call
[470/475] Linking target tests/ringer
[471/475] Linking target tests/dbus
[472/475] Linking target tests/contacts
[473/475] Linking target doc/libcalls-doc.so
[474/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[475/475] Linking target tests/application
buildPhase completed in 4 minutes 19 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- chatty

  :x: 3 packages failed to build:

- calls
- calls.devdoc
- deepin.dde-gsettings-schemas

  :white_check_mark: 184 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- astal.cava
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cava
- cavalcade
- cavalcade.dist
- cavalier
- cheese
- cheese.devdoc
- cheese.man
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- deepin.dde-control-center
- deepin.dde-control-center.dev
- deepin.dde-device-formatter
- deepin.dde-file-manager
- deepin.dde-network-core
- deepin.dde-session-shell
- deepin.dde-session-shell.dev
- deepin.deepin-anything
- deepin.deepin-compressor
- deepin.deepin-pw-check
- deepin.udisks2-qt5
- deepin.util-dfm
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolutionWithPlugins
- exaile
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-recipes
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprpanel
- iniparser
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libcava
- libgdata
- libgdata.dev
- libgdata.installedTests
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-settings-daemon-wrapped
- mate.mate-utils
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- monitor
- mpd-notification
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- netatalk
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- rapid-photo-downloader
- rapid-photo-downloader.dist
- spaceFM
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks (udisks2)
- udisks.dev (udisks2.dev)
- udisks.devdoc (udisks2.devdoc)
- udisks.man (udisks2.man)
- unity-test
- unity-test.dev
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- waybar

---

Error logs: `aarch64-linux`

calls
<pre>[460/475] Linking target plugins/provider/tests/srtp
[461/475] Linking target plugins/provider/tests/sip
[462/475] Linking target plugins/provider/tests/sdp-crypto
[463/475] Linking target tests/emergency-call-types
[464/475] Linking target tests/util
[465/475] Linking target tests/services/calls-dbus-server
[466/475] Linking target tests/manager
[467/475] Linking target tests/plugins
[468/475] Linking target tests/ui-call
[469/475] Linking target tests/settings
[470/475] Linking target tests/ringer
[471/475] Linking target tests/dbus
[472/475] Linking target tests/contacts
[473/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[474/475] Linking target doc/libcalls-doc.so
[475/475] Linking target tests/application
buildPhase completed in 3 minutes 15 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
bwrap: setting up uid map: Permission denied</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- cava
- cavalcade
- cavalcade.dist
- iniparser
- libcava
- unity-test
- unity-test.dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- cava
- cavalcade
- cavalcade.dist
- iniparser
- libcava
- unity-test
- unity-test.dev
