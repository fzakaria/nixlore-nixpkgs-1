From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sat, 02 Dec 2023 06:41:02 +0000
Message-ID: <271071.c1837061863@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-1837061863
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building electron a couple of times took a while.

Result of `nixpkgs-review pr 271071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- appimage-run-tests

  4 packages failed to build:

- ciscoPacketTracer7
- flexoptix-app
- houdini
- pureref

  154 packages built:

- Sylk
- altair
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
- caprine-bin
- chrysalis
- cider
- codux
- conda
- cozy-drive
- crypto-org-wallet
- davinci-resolve
- devdocs-desktop
- dropbox
- dropbox-cli
- dropbox-cli.nautilusExtension
- electron-mail
- electronplayer
- esphome
- esphome.dist
- expressvpn
- firefly-desktop
- fluent-reader
- framesh
- fspy
- game-rs
- hamsket
- heroic
- hifile
- hover
- immersed-vr
- insync
- irccloud
- itch
- jbrowse
- jetbrains-toolbox
- joplin-desktop
- keet
- kingstvis
- kodiPackages.steam-launcher
- lbry
- ldtk
- ledger-live-desktop
- left4gore-bin
- lens
- lightworks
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
- mobilecoin-wallet
- mockoon
- molotov
- motrix
- museeks
- mycrypto
- neo4j-desktop
- nextflow
- notable
- notesnook
- notion-app-enhanced
- nuclear
- onlyoffice-bin_7_5
- openlens
- osu-lazer-bin
- p3x-onenote
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudioviewer
- platformio
- playonlinux
- plex
- plexamp
- polypane
- protontricks
- protontricks.dist
- protonup-qt
- quartus-prime-lite
- radicle-upstream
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
- teensyduino
- timeular
- todoist-electron
- trezor-suite
- tusk
- typora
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
- ytmdesktop
- zecwallet-lite
- zettlr
- zulip

The remaining failures are due to `requireFile` and a 404.
