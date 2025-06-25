From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Wed, 25 Jun 2025 22:59:17 +0000
Message-ID: <388787.c3006473692@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#issuecomment-3006473692
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388787`

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/15886527330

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
[468/475] Linking target tests/ui-call
[469/475] Linking target tests/settings
[470/475] Linking target tests/ringer
[471/475] Linking target tests/dbus
[472/475] Linking target tests/contacts
[473/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[474/475] Linking target doc/libcalls-doc.so
[475/475] Linking target tests/application
buildPhase completed in 4 minutes 38 seconds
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
<pre>[460/475] Linking target plugins/provider/tests/media
[461/475] Linking target plugins/provider/tests/srtp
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
[473/475] Linking target doc/libcalls-doc.so
[474/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[475/475] Linking target tests/application
buildPhase completed in 2 minutes 48 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
bwrap: setting up uid map: Permission denied</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- cava
- cavalcade
- cavalcade.dist
- iniparser
- libcava
- unity-test
- unity-test.dev

---

Error logs: `x86_64-darwin`

unity-test
<pre>Should Runner_testRunnerGenerator_DefaultsThroughOptions
sh: gcc: command not found
rake aborted!
Command failed. (Returned 127)
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile_helper.rb:178:in `execute'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile_helper.rb:141:in `compile'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1257:in `runner_test'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1331:in `block (2 levels) in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile_helper.rb:87:in `should'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1312:in `block in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1309:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1309:in `<top (required)>'
<internal:/nix/store/sddfr02mywww33rs8h8d37ijc0cjc1sx-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
<internal:/nix/store/sddfr02mywww33rs8h8d37ijc0cjc1sx-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile:57:in `block (3 levels) in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile:56:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile:56:in `block (2 levels) in <top (required)>'
/nix/store/iimqqfjn0irv17dkg43vzram8dsz8fii-ruby3.3-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
Tasks: TOP => default => all => test:all => test:scripts
(See full trace by running task with --trace)</pre>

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
