From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: add libthai
Date: Thu, 07 Dec 2023 03:28:28 +0000
Message-ID: <271170.c1844196491@nixpkgs.nixlore.dev>
In-Reply-To: <271170@nixpkgs.nixlore.dev>
References: <271170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271170#issuecomment-1844196491
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing this. For future reference, please know that nix offers better ux for such:
```bash
nix run github:NixOS/nixpkgs/refs/pull/271170/head#immersed-vr
```
Result of `nixpkgs-review pr 271170` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- golden-cheetah-bin

  1 package blacklisted:

- appimage-run-tests

  4 packages failed to build:

- flexoptix-app
- pureref
- radicle-upstream
- timeular

  84 packages built:

- Sylk
- altair
- anki-bin
- anytype
- appimage-run
- bazecor
- beekeeper-studio
- beeper
- betterdiscord-installer
- bloomrpc
- bootstrap-studio
- buttercup-desktop
- caprine-bin
- chrysalis
- cider
- codux
- cozy-drive
- crypto-org-wallet
- davinci-resolve
- devdocs-desktop
- electron-mail
- electronplayer
- firefly-desktop
- fluent-reader
- framesh
- fspy
- hamsket
- hifile
- immersed-vr
- irccloud
- jbrowse
- jetbrains-toolbox
- joplin-desktop
- keet
- lbry
- ldtk
- ledger-live-desktop
- lens
- losslesscut-bin
- lunar-client
- lunatask
- marktext
- mathpix-snipping-tool
- mendeley
- mobilecoin-wallet
- mockoon
- molotov
- motrix
- museeks
- mycrypto
- neo4j-desktop
- notable
- notesnook
- notion-app-enhanced
- nuclear
- openlens
- osu-lazer-bin
- p3x-onenote
- plexamp
- polypane
- protonup-qt
- rambox
- raven-reader
- remnote
- requestly
- saleae-logic-2
- session-desktop
- simplex-chat-desktop
- sonixd
- ssb-patchwork
- station
- steam-rom-manager
- todoist-electron
- trezor-suite
- tusk
- upscayl
- via
- vial
- wootility
- xlights
- ytmdesktop
- zecwallet-lite
- zettlr
- zulip

The failures are present on master
