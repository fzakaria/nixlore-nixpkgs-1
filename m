From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Wed, 24 Apr 2024 15:48:53 +0000
Message-ID: <271071.c2075271832@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-2075271832
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- itch
- radicle-upstream

  2 packages blacklisted:

- appimage-run-tests
- nixos-install-tools

  5 packages failed to build:

- badlion-client
- ciscoPacketTracer7
- houdini
- pdfstudio2023
- pdfstudioviewer

  168 packages built:

- Sylk
- altair
- alvr
- am2rlauncher
- android-studio
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anytype
- appimage-run
- arduino
- arduino-ci
- arduino-cli
- arduino-core
- arduino-ide
- bazecor
- beekeeper-studio
- beeper
- betterdiscord-installer
- beyond-identity
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- bloomrpc
- bootstrap-studio
- bottles
- buttercup-desktop
- caido
- caprine-bin
- chrysalis
- cider
- codux
- conda
- cozy-drive
- crypto-org-wallet
- deskreen
- devdocs-desktop
- dropbox
- dropbox-cli
- dropbox-cli.nautilusExtension
- electron-mail
- electronplayer
- esphome
- esphome.dist
- expressvpn
- fahclient
- firefly-desktop
- flexoptix-app
- fluent-reader
- framesh
- game-rs
- hamsket
- heroic
- hifile
- hoppscotch
- hover
- immersed-vr
- irccloud
- jan
- jbrowse
- jetbrains-toolbox
- joplin-desktop
- kchat
- keet
- kingstvis
- kmeet
- kodiPackages.steam-launcher
- lbry
- ldtk
- ledger-live-desktop
- left4gore-bin
- lens
- lightworks
- listen1
- lmstudio
- losslesscut-bin
- lunar-client
- lunatask
- lutris
- lutris-free
- marktext
- mate.caja-dropbox
- mathpix-snipping-tool
- mendeley
- minigalaxy
- minigalaxy.dist
- miru
- mobilecoin-wallet
- mockoon
- molotov
- motrix
- mqttx
- museeks
- mycrypto
- neo4j-desktop
- nextflow
- nosql-workbench
- notable
- notesnook
- notion-app-enhanced
- nuclear
- onlyoffice-bin_latest
- openlens
- osu-lazer-bin
- p3x-onenote
- parsify
- pdfstudio2021
- pdfstudio2022
- platformio
- playonlinux
- plex
- plexamp
- polypane
- protontricks
- protontricks.dist
- protonup-qt
- pureref
- quartus-prime-lite
- rambox
- raven-reader
- remnote
- requestly
- saleae-logic-2
- session-desktop
- shticker-book-unwritten
- sidequest
- simplex-chat-desktop
- sonixd
- space-station-14-launcher
- spacedrive
- sparrow
- ssb-patchwork
- station
- steam
- steam-rom-manager
- steam-run
- steam-small
- steam-tui
- steamPackages.steam-fhsenv-without-steam
- steamPackages.steamcmd
- svp
- teensyduino
- timeular
- todoist-electron
- trezor-suite
- tusk
- tutanota-desktop
- typora
- unigine-superposition
- unityhub
- unvanquished
- upscayl
- via
- vial
- vmware-workstation
- vscode-fhs
- vscodium-fhs
- wootility
- xivlauncher
- xlights
- zecwallet-lite
- zettlr
- zulip

failures are due to `requireFile`, except for `badlion-client` which has a hash error
