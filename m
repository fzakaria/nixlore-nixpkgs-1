From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f2fs-tools: build with lz4 lzo
Date: Fri, 14 Jun 2024 19:49:52 +0000
Message-ID: <319300.c2168663309@nixpkgs.nixlore.dev>
In-Reply-To: <319300@nixpkgs.nixlore.dev>
References: <319300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319300#issuecomment-2168663309
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319300` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- deepin.deepin-album
- mailnagWithPlugins
- mailnagWithPlugins.dist
- rabbitvcs
- rabbitvcs.cli
- rabbitvcs.dist
- xmonad_log_applet

  1 package failed to build:

- CuboCore.coreterminal

  177 packages built:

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
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- calls
- calls.devdoc
- cantata
- chatty
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.nemo
- cinnamon.nemo-fileroller
- cinnamon.nemo-python
- cinnamon.nemo-with-extensions
- cinnamon.nemo.dev
- clementine
- deepin.dde-device-formatter
- deepin.dde-file-manager
- deepin.dde-gsettings-schemas
- deepin.deepin-compressor
- deepin.deepin-music
- deepin.udisks2-qt5
- deepin.util-dfm
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server (gnome.evolution-data-server)
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev (gnome.evolution-data-server.dev)
- evolution-ews
- evolutionWithPlugins
- exaile
- f2fs-tools
- folks
- folks.dev
- folks.devdoc
- gfbgraph
- gfbgraph.dev
- gfbgraph.devdoc
- gitg (gnome.gitg)
- gnome-browser-connector
- gnome-multi-writer
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-photos
- gnome-photos.installedTests
- gnome-recipes
- gnome.cheese
- gnome.cheese.devdoc
- gnome.cheese.man
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-disk-utility
- gnome.gnome-flashback
- gnome.gnome-music
- gnome.gnome-notes
- gnome.gnome-online-miners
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
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnome.totem
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- libgdata
- libgdata.dev
- libgdata.installedTests
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libsForQt5.partitionmanager (plasma5Packages.partitionmanager)
- libzapojit
- libzapojit.dev
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-security-privacy
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-settings-daemon-wrapped
- mate.mate-utils
- mediawriter
- mojave-gtk-theme
- monitor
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
- psensor
- rapid-photo-downloader
- rapid-photo-downloader.dist
- spaceFM
- swaynotificationcenter
- udiskie
- udiskie.dist
- udisks (udisks2)
- udisks.dev (udisks2.dev)
- udisks.devdoc (udisks2.devdoc)
- udisks.man (udisks2.man)
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- whitesur-gtk-theme
