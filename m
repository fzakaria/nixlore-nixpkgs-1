From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iniparser: 4.2.4 -> 4.2.5
Date: Tue, 14 Jan 2025 23:32:52 +0000
Message-ID: <373126.r2551247932@nixpkgs.nixlore.dev>
In-Reply-To: <373126@nixpkgs.nixlore.dev>
References: <373126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373126#pullrequestreview-2551247932
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373126`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- mailnagWithPlugins
- mailnagWithPlugins.dist
- xmonad_log_applet

  :x: 1 package failed to build:

- apacheHttpdPackages.mod_tile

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
- CuboCore.corestuff
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- astal.mpris
- ayatana-indicator-datetime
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
- gfbgraph
- gfbgraph.dev
- gfbgraph.devdoc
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
- libzapojit
- libzapojit.dev
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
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
- nemo-python
- nemo-with-extensions
- nemo.dev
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
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- waybar

---

`apacheHttpdPackages.mod_tile`:
```
      Start  6: render_expired
 6/25 Test  #6: render_expired ...................***Timeout  60.06 sec
Rendering client

      Start  7: render_list
 7/25 Test  #7: render_list ......................***Timeout  60.06 sec
Rendering client

      Start  8: render_old
 8/25 Test  #8: render_old .......................***Timeout  60.06 sec
Rendering old tiles
[...]
88% tests passed, 3 tests failed out of 25

Total Test time (real) = 213.64 sec

The following tests FAILED:
	 6 - render_expired (Timeout)
	 7 - render_list (Timeout)
	 8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8
```
Looks identical to the [current failure on aarch64 Hydra](https://hydra.nixos.org/build/285323523), except that I'm on x86_64. Very likely to be unrelated.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
