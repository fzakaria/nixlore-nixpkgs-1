From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Mon, 14 Jul 2025 02:47:22 +0000
Message-ID: <388787.r3014635810@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#pullrequestreview-3014635810
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 388787`
Commit: `c811cf1dbb9624f0a55ffad8baa355166ea0d1c2`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- CuboCore.corestuff
- mailnagWithPlugins
- mailnagWithPlugins.dist
- xmonad_log_applet

  :x: 17 packages failed to build:

- CuboCore.coretoppings
- almanah
- apacheHttpdPackages.mod_tile
- ayatana-indicator-datetime
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- deepin.dde-gsettings-schemas
- deepin.dde-network-core
- deepin.dde-session-shell
- deepin.dde-session-shell.dev
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- nemo-seahorse
- pantheon.elementary-greeter
- themechanger

  :white_check_mark: 178 packages built:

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
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- astal.cava
- astal.mpris
- blivet-gui
- blivet-gui.dist
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- calls
- calls.devdoc
- cantata
- cava
- cavalcade
- cavalcade.dist
- cavalier
- cheese
- cheese.devdoc
- cheese.man
- clementine
- deepin.dde-control-center
- deepin.dde-control-center.dev
- deepin.dde-device-formatter
- deepin.dde-file-manager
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
- nemo-with-extensions
- nemo.dev
- netatalk
- ns-usbloader
- pantheon.elementary-calendar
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
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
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

apacheHttpdPackages.mod_tile
<pre>21/25 Test #19: status_and_dirty_webp ............   Passed    2.45 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.01 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.04 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.03 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.05 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 218.90 sec

The following tests FAILED:
	  6 - render_expired (Timeout)
	  7 - render_list (Timeout)
	  8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
