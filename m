From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Add libsecret for bitwarden
Date: Mon, 23 Sep 2024 15:17:13 +0000
Message-ID: <343845.c2368611308@nixpkgs.nixlore.dev>
In-Reply-To: <343845@nixpkgs.nixlore.dev>
References: <343845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343845#issuecomment-2368611308
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343845` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- fspy
- golden-cheetah-bin

  1 package blacklisted:

- appimage-run-tests

  128 packages built:

- altair
- alvr
- anki-bin
- anytype
- appimage-run
- archipelago
- archipelago-minecraft
- arduino-ide
- badlion-client
- bazecor
- beekeeper-studio
- beeper
- betterdiscord-installer
- bloomrpc
- bootstrap-studio
- buttercup-desktop
- caido
- caprine-bin
- chatzone-desktop
- chrysalis
- cider
- clash-nyanpasu
- clickup
- clockify
- code-cursor
- codux
- cozy-drive
- crypto-org-wallet
- davinci-resolve
- davinci-resolve-studio
- dbgate
- deskreen
- devdocs-desktop
- dopamine
- electron-mail
- electronplayer
- everdo
- fflogs
- firefly-desktop
- flexoptix-app
- fluent-reader
- framesh
- gearlever
- hamrs
- hamsket
- heptabase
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
- lbry
- ldtk
- ledger-live-desktop
- lens
- librewolf-bin
- listen1
- lmstudio
- losslesscut-bin
- lunar-client
- lunatask
- marktext
- mathpix-snipping-tool
- mendeley
- miru
- mobilecoin-wallet
- mockoon
- molotov
- motrix
- mqttx
- muffon
- museeks
- mycrypto
- neo4j-desktop
- nosql-workbench
- notable
- notesnook
- notion-app-enhanced
- nuclear
- osu-lazer-bin
- p3x-onenote
- paperlib
- parsify
- pinokio
- plexamp
- polypane
- protonup-qt
- pureref
- quba
- railway-wallet
- rambox
- raven-reader
- remnote
- requestly
- rquickshare
- saleae-logic-2
- session-desktop
- simplex-chat-desktop
- snipaste
- sonixd
- sozi
- ssb-patchwork
- station
- status-im
- steam-rom-manager
- sylk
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
- xlights
- zecwallet-lite
- zettlr
- zulip

I ran `nix-build -A appimage-run.tests` manually.
