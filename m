From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.12 -> 6.13
Date: Sun, 16 Feb 2025 17:50:43 +0000
Message-ID: <382606.c2661545465@nixpkgs.nixlore.dev>
In-Reply-To: <382606@nixpkgs.nixlore.dev>
References: <382606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382606#issuecomment-2661545465
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures of `btrfsutil`  seem to be caused by [83bd999c3edb09839524688063dd6d4ed4fb4b73](https://github.com/kdave/btrfs-progs/commit/83bd999c3edb09839524688063dd6d4ed4fb4b73).

`plasticity` also fails on `master`.

The package tests of `btrfs-progs` and the nixos test `bees` passed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382606`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- mailnagWithPlugins
- mailnagWithPlugins.dist
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- xmonad_log_applet

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 11 packages failed to build:

- ayatana-indicator-datetime
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- plasticity
- python312Packages.btrfsutil
- python312Packages.btrfsutil.dist
- python313Packages.btrfsutil
- python313Packages.btrfsutil.dist

  :white_check_mark: 249 packages built:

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
- airlift
- airlift.dist
- almanah
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- astal.mpris
- bees
- blivet-gui
- blivet-gui.dist
- btrbk
- btrfs-assistant
- btrfs-auto-snapshot
- btrfs-list
- btrfs-progs
- btrfs-snap
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- buildah
- buildah-unwrapped
- buildah-unwrapped.man
- buildah.man
- calls
- calls.devdoc
- cantata
- charliecloud
- cheese
- cheese.devdoc
- cheese.man
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- containerd
- containerd.doc
- containerd.man
- cri-o
- cri-o-unwrapped
- cri-o-unwrapped.man
- cri-o.man
- dduper
- deepin.dde-device-formatter
- deepin.dde-file-manager
- deepin.dde-gsettings-schemas
- deepin.deepin-anything
- deepin.deepin-compressor
- deepin.udisks2-qt5
- deepin.util-dfm
- devcontainer
- dive
- docker
- docker-gc
- docker-sbom
- docker_25
- docker_26
- dockle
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
- flintlock
- fn-cli
- folks
- folks.dev
- folks.devdoc
- geary
- gfbgraph
- gfbgraph.dev
- gfbgraph.devdoc
- gitg
- glusterfs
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
- gomanagedocker
- grilo-plugins
- gvfs
- gvfs.debug
- handheld-daemon
- handheld-daemon.dist
- k3s
- k3s_1_29
- k3s_1_30
- k3s_1_31
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- kraft
- krunvm
- kubeclarity
- libgdata
- libgdata.dev
- libgdata.installedTests
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libsForQt5.partitionmanager
- libzapojit
- libzapojit.dev
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lxd-lts
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-settings-daemon-wrapped
- mate.mate-utils
- matrix-gtk-theme
- mediawriter
- mkosi
- mkosi.dist
- mkosi.man
- mojave-gtk-theme
- monitor
- nemo
- nemo-fileroller
- nemo-python
- nemo-with-extensions
- nemo.dev
- nix-prefetch-docker
- nomad-driver-containerd
- ns-usbloader
- nvfetcher
- ostree-rs-ext
- out-of-tree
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
- pipework
- planify
- podman
- podman.man
- python312Packages.blivet
- python312Packages.blivet.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- rapid-photo-downloader
- rapid-photo-downloader.dist
- skopeo
- skopeo.man
- snapper
- snapper-gui
- snapper-gui.dist
- spaceFM
- swaynotificationcenter
- timeshift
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
- veracrypt
- vifm-full
- vimix-gtk-themes
- werf
