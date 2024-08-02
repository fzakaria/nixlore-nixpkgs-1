From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undmg: 1.1.0 -> 1.1.0-unstable-2024-08-02
Date: Fri, 02 Aug 2024 18:36:23 +0000
Message-ID: <331826.c2265938063@nixpkgs.nixlore.dev>
In-Reply-To: <331826@nixpkgs.nixlore.dev>
References: <331826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331826#issuecomment-2265938063
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331826` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- _1password-gui
- _1password-gui-beta
- adb-sync
- aefs
- eris-go
- eris-go.man
- littlefs-fuse
- mpy-utils
- mpy-utils.dist
- mtpfs
- python311Packages.fuse
- python311Packages.fuse.dist
- python312Packages.fuse
- python312Packages.fuse.dist
- tup
- tup.bin
- tup.man
- unionfs-fuse

  86 packages failed to build:

- acquire (python312Packages.acquire)
- acquire.dist (python312Packages.acquire.dist)
- afuse
- backintime-common
- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
- borgmatic
- borgmatic.dist
- breitbandmessung
- celeste
- deskew
- diffoscope
- diffoscope.dist
- diffoscope.man
- dolbybcsoftwaredecode
- emborg (python312Packages.emborg)
- emborg.dist (python312Packages.emborg.dist)
- fpc
- git-annex-remote-rclone
- jetbrains.mps
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside
- libbde
- moosefs
- p4v
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- prometheus-restic-exporter
- python311Packages.acquire
- python311Packages.acquire.dist
- python311Packages.dissect
- python311Packages.dissect-target
- python311Packages.dissect-target.dist
- python311Packages.dissect.dist
- python311Packages.emborg
- python311Packages.emborg.dist
- python312Packages.dissect
- python312Packages.dissect-target
- python312Packages.dissect-target.dist
- python312Packages.dissect.dist
- python312Packages.llfuse
- python312Packages.llfuse.dist
- qemu-python-utils
- qemu-python-utils.dist
- rclone
- rclone.man
- reaper
- rectangle-pro
- restic
- resticprofile
- restique
- s3backer
- s3fs
- sbclPackages.cl-fuse
- sbclPackages.cl-fuse-meta-fs
- sbclPackages.query-fs
- scilab-bin
- securefs
- sensible-side-buttons
- sequelpro
- slack
- spacedrive
- spotify
- spotube
- sqlar
- squashfuse
- sshfs
- stats
- svnfs
- synology-drive-client
- telepresence2
- utm
- vlc-bin
- vlc-bin-universal
- warp-terminal
- wdfs
- wiimms-iso-tools
- wimlib
- xidel
- xld

  97 packages built:

- _9pfs
- acd-cli
- acd-cli.dist
- adbfs-rootless
- afflib
- android-file-transfer
- anki-bin
- apfs-fuse
- apparency
- arc-browser
- archivemount
- avfs
- bindfs
- boxfs
- btfs
- caprine-bin
- catcli
- catcli.dist
- chickenPackages_5.chickenEggs.fuse
- cryfs
- cryptor
- curlftpfs
- darling-dmg
- dbeaver-bin
- discord
- discord-canary
- discord-development
- discord-ptb
- dislocker
- dpt-rp1-py
- dpt-rp1-py.dist
- encfs
- exfat
- ext4fuse
- fuse (macfuse-stubs)
- fuse-archive
- fuse-ext2
- gitfs
- gitfs.dist
- gocryptfs
- grandperspective
- hexfiend
- hidden-bar
- hoppscotch
- httpdirfs
- httpfs2
- hubicfuse
- ifuse
- iina
- immersed-vr
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-bin)
- jmtpfs
- karabiner-elements
- karabiner-elements.driver
- keeweb
- lens
- libreoffice-bin
- lmstudio
- localsend
- mos
- mp3fs
- ntfs3g
- ntfs3g.dev
- ntfs3g.doc
- ntfs3g.man
- numi
- obsidian
- pika
- python311Packages.fusepy
- python311Packages.fusepy.dist
- python311Packages.htmllistparse
- python311Packages.htmllistparse.dist
- python311Packages.llfuse
- python311Packages.llfuse.dist
- python311Packages.ratarmount
- python311Packages.ratarmount.dist
- python312Packages.fusepy
- python312Packages.fusepy.dist
- python312Packages.htmllistparse
- python312Packages.htmllistparse.dist
- ratarmount (python312Packages.ratarmount)
- ratarmount.dist (python312Packages.ratarmount.dist)
- raycast
- realvnc-vnc-viewer
- rectangle
- roam-research
- romdirfs
- skimpdf
- undmg
