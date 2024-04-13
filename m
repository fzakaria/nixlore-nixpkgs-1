From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio-paranoia: 10.2+0.94+2 -> 10.2+2.0.1
Date: Sat, 13 Apr 2024 22:30:38 +0000
Message-ID: <296784.c2053780388@nixpkgs.nixlore.dev>
In-Reply-To: <296784@nixpkgs.nixlore.dev>
References: <296784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296784#issuecomment-2053780388
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296784` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- gnomeExtensions.easyScreenCast
- mailnagWithPlugins
- mailnagWithPlugins.dist
- rabbitvcs
- rabbitvcs.cli
- rabbitvcs.dist
- xmonad_log_applet

  1 package failed to build:

- valent

  117 packages built:

- abcde
- adapta-gtk-theme
- almanah
- audacious (audaciousQt5)
- audacious-plugins
- ayatana-indicator-datetime
- boca
- bubblemail
- bubblemail.dist
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- calls
- calls.devdoc
- chatty
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.nemo
- cinnamon.nemo-fileroller
- cinnamon.nemo-python
- cinnamon.nemo-with-extensions
- cinnamon.nemo.dev
- clementine
- cmus
- cyanrip
- endeavour
- evolution
- evolution-data-server (gnome.evolution-data-server)
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev (gnome.evolution-data-server.dev)
- evolution-ews
- evolutionWithPlugins
- folks
- folks.dev
- folks.devdoc
- freac
- gfbgraph
- gfbgraph.dev
- gfbgraph.devdoc
- gjay
- gnome-browser-connector
- gnome-online-accounts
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
- gnome.gnome-flashback
- gnome.gnome-initial-setup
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
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnome.totem
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- libcdio-paranoia
- libgdata
- libgdata.dev
- libgdata.installedTests
- libzapojit
- libzapojit.dev
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-security-privacy
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- mojave-gtk-theme
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- pragha
- vimix-gtk-themes
- whipper
- whipper.dist
- whipper.man
- whitesur-gtk-theme

valent also fails on hydra
