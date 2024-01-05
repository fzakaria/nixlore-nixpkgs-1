From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 05 Jan 2024 02:45:42 +0000
Message-ID: <271071.c1878048668@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-1878048668
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have forgot to add `--post-results` to the run i started right before leaving. Sorry for being unresponsive during the holidays.

Result of `nixpkgs-review pr 271071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- electron-fiddle
- golden-cheetah-bin
- runescape

  1 package blacklisted:

- appimage-run-tests

  63 packages failed to build:

- altair
- arduino-ide
- badlion-client
- bazecor
- beekeeper-studio
- beeper
- bloomrpc
- bootstrap-studio
- buttercup-desktop
- caprine-bin
- chrysalis
- cider
- ciscoPacketTracer7
- codux
- esphome
- esphome.dist
- firefly-desktop
- flexoptix-app
- fluent-reader
- framesh
- fspy
- hifile
- houdini
- immersed-vr
- jbrowse
- jetbrains-toolbox
- joplin-desktop
- keet
- ledger-live-desktop
- losslesscut-bin
- lunar-client
- lunatask
- marktext
- mendeley
- mockoon
- molotov
- motrix
- museeks
- notable
- notesnook
- nuclear
- openlens
- osu-lazer-bin
- pdfstudioviewer
- plexamp
- polypane
- protonup-qt
- pureref
- radicle-upstream
- raven-reader
- remnote
- requestly
- session-desktop
- simplex-chat-desktop
- sonixd
- spacedrive
- timeular
- todoist-electron
- tusk
- upscayl
- wootility
- zecwallet-lite
- zulip

  99 packages built:

- Sylk
- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anytype
- appimage-run
- arduino
- arduino-ci
- arduino-cli
- arduino-core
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
- bottles
- conda
- cozy-drive
- crypto-org-wallet
- devdocs-desktop
- dropbox
- dropbox-cli
- dropbox-cli.nautilusExtension
- electron-mail
- electronplayer
- expressvpn
- fahclient
- game-rs
- hamsket
- heroic
- hover
- insync
- irccloud
- itch
- kingstvis
- kodiPackages.steam-launcher
- lbry
- ldtk
- left4gore-bin
- lens
- lightworks
- lutris
- lutris-free
- mate.caja-dropbox
- mathpix-snipping-tool
- minigalaxy
- minigalaxy.dist
- mobilecoin-wallet
- mycrypto
- neo4j-desktop
- nextflow
- notion-app-enhanced
- onlyoffice-bin_7_5 (onlyoffice-bin_latest)
- p3x-onenote
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- platformio
- playonlinux
- plex
- protontricks
- protontricks.dist
- quartus-prime-lite
- rambox
- saleae-logic-2
- shticker-book-unwritten
- sidequest
- space-station-14-launcher
- sparrow
- ssb-patchwork
- station
- steam (steamPackages.steam-fhsenv)
- steam-rom-manager
- steam-run
- steam-small (steamPackages.steam-fhsenv-small)
- steam-tui
- steamPackages.steam-fhsenv-without-steam
- steamcmd (steamPackages.steamcmd)
- teensyduino
- trezor-suite
- typora
- unigine-superposition
- unityhub
- unvanquished
- via
- vial
- vmware-workstation
- vscode-fhs
- vscodium-fhs
- xivlauncher
- xlights
- ytmdesktop
- zettlr

EDIT: i'm a silly goose. Creating a full rebuild is easy, just touch some white space. Merge this whenever
