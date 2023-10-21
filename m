From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 21 Oct 2023 16:39:01 +0000
Message-ID: <262506.c1773852987@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#issuecomment-1773852987
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- flexoptix-app
- houdini
- pureref
- radicle-upstream

  102 packages built:

- Sylk
- altair
- android-studio
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- anytype
- arduino-ci
- arduino-cli
- beekeeper-studio
- beeper
- betterdiscord-installer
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
- burpsuite
- buttercup-desktop
- caprine-bin
- chrysalis
- cider
- cockroachdb-bin
- codux
- cozy-drive
- crypto-org-wallet
- devdocs-desktop
- electron-mail
- electronplayer
- fahclient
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
- ledger-live-desktop
- left4gore-bin
- lens
- lightworks
- localsend
- losslesscut-bin
- lunar-client
- lunatask
- marktext
- mathpix-snipping-tool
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
- onlyoffice-bin_7_4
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
- space-station-14-launcher
- station
- timeular
- trezor-suite
- tusk
- uhk-agent
- uhk-udev-rules
- upscayl
- via
- vial
- wootility
- xlights
- ytmdesktop
- zecwallet-lite
- zettlr
- zettlr-beta
- zulip

`flexoptix-app`, `houdini` and `pureref` failed because of download issues. `radicle-upstream` failed because `error: auto-patchelf could not satisfy dependency libgcc_s.so.1`.
