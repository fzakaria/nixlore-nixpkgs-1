From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew110: fix cross compiling
Date: Sat, 08 Jun 2024 18:00:38 +0000
Message-ID: <314452.c2156122557@nixpkgs.nixlore.dev>
In-Reply-To: <314452@nixpkgs.nixlore.dev>
References: <314452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314452#issuecomment-2156122557
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314452` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- fspy
- golden-cheetah-bin
- itch

  1 package blacklisted:

- appimage-run-tests

  1 package failed to build:

- badlion-client

  125 packages built:

- Sylk
- altair
- alvr
- anki-bin
- anytype
- appimage-run
- arduino-ide
- bazecor
- beekeeper-studio
- beeper
- betterdiscord-installer
- bino3d
- bloomrpc
- bootstrap-studio
- buttercup-desktop
- caido
- caprine-bin
- chrysalis
- cider
- clockify
- codux
- cozy-drive
- crypto-org-wallet
- davinci-resolve
- davinci-resolve-studio
- deskreen
- devdocs-desktop
- electron-mail
- electronplayer
- fflogs
- firefly-desktop
- flexoptix-app
- fluent-reader
- framesh
- game-rs
- glew110
- glew110.dev
- hamsket
- hifile
- hoppscotch
- httpie-desktop
- immersed-vr
- insomnia
- irccloud
- jan
- jbrowse
- jetbrains-toolbox
- joplin-desktop
- kchat
- keet
- kmeet
- kodiPackages.steam-launcher
- lbry
- ldtk
- ledger-live-desktop
- lens
- listen1
- lmstudio
- losslesscut-bin
- lunar-client
- lunatask
- lutris
- marktext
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
- nosql-workbench
- notable
- notesnook
- notion-app-enhanced
- nuclear
- openlens
- osu-lazer-bin
- p3x-onenote
- parsify
- playonlinux
- plexamp
- polypane
- protontricks
- protontricks.dist
- protonup-qt
- pureref
- rambox
- raven-reader
- remnote
- requestly
- saleae-logic-2
- session-desktop
- simplex-chat-desktop
- sonixd
- spacedrive
- ssb-patchwork
- station
- steam (steamPackages.steam-fhsenv)
- steam-rom-manager
- steam-run
- steam-small (steamPackages.steam-fhsenv-small)
- steam-tui
- steamPackages.steam-fhsenv-without-steam
- steamcmd (steamPackages.steamcmd)
- timeular
- todoist-electron
- trezor-suite
- tusk
- tutanota-desktop
- upscayl
- via
- vial
- wootility
- wowup-cf
- xivlauncher
- xlights
- zecwallet-lite
- zettlr
- zulip

Only failure is an unrelated hash mismatch.
