From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hydrus: 609 -> 612, move to by-name, fix on darwin
Date: Fri, 07 Mar 2025 00:44:16 +0000
Message-ID: <387547.c2705259516@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547#issuecomment-2705259516
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 387547`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- elementsd-simplicity

  :white_check_mark: 65 packages built:

- aerc
- alephone
- alephone.icons
- atomic-swap
- basicswap
- basicswap.dist
- bitcoin
- bitcoin-abc
- bitcoind
- bitcoind-abc
- bitcoind-knots
- blockstream-electrs
- chiaki-ng
- dante
- dolphin-emu
- dolphin-emu-primehack
- drawpile
- eiskaltdcpp
- elements
- elementsd
- flycast
- fragments
- gridcoin-research
- groestlcoin
- groestlcoind
- hydrus
- hydrus.doc
- i2pd
- libtransmission_3
- libtransmission_3.apparmor
- libtransmission_4
- libtransmission_4.apparmor
- lutris
- lutris-free
- miniupnpc
- monero-cli
- monero-cli.source
- monero-gui
- namecoind
- particl-core
- pshs
- qodem
- retroshare
- sunshine
- swiften
- torrential
- transmission_3
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor
- transmission_3_noSystemd
- transmission_3_noSystemd.apparmor
- transmission_4
- transmission_4-gtk
- transmission_4-gtk.apparmor
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt.apparmor (transmission_4-qt5.apparmor)
- transmission_4-qt6
- transmission_4-qt6.apparmor
- transmission_4.apparmor
- warzone2100
- yaup
- zeroadPackages.zeroad-unwrapped

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- basicswap
- basicswap.dist
- particl-core

  :x: 1 package failed to build:

- elementsd-simplicity

  :white_check_mark: 59 packages built:

- aerc
- alephone
- alephone.icons
- atomic-swap
- bitcoin
- bitcoin-abc
- bitcoind
- bitcoind-abc
- bitcoind-knots
- chiaki-ng
- dante
- dolphin-emu
- dolphin-emu-primehack
- drawpile
- eiskaltdcpp
- elements
- elementsd
- flycast
- fragments
- gridcoin-research
- groestlcoin
- groestlcoind
- hydrus
- hydrus.doc
- i2pd
- libtransmission_3
- libtransmission_3.apparmor
- libtransmission_4
- libtransmission_4.apparmor
- miniupnpc
- monero-cli
- monero-cli.source
- monero-gui
- namecoind
- pshs
- qodem
- retroshare
- sunshine
- swiften
- torrential
- transmission_3
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor
- transmission_3_noSystemd
- transmission_3_noSystemd.apparmor
- transmission_4
- transmission_4-gtk
- transmission_4-gtk.apparmor
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt.apparmor (transmission_4-qt5.apparmor)
- transmission_4-qt6
- transmission_4-qt6.apparmor
- transmission_4.apparmor
- warzone2100
- yaup
- zeroadPackages.zeroad-unwrapped

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- bitcoin-abc
- bitcoind-abc
- dolphin-emu-primehack
- drawpile
- warzone2100
- yaup

  :x: 2 packages failed to build:

- dolphin-emu
- elementsd-simplicity

  :white_check_mark: 34 packages built:

- aerc
- bitcoin
- bitcoind
- bitcoind-knots
- dante
- elements
- elementsd
- groestlcoin
- groestlcoind
- hydrus
- hydrus.doc
- i2pd
- libtransmission_3
- libtransmission_3.apparmor
- libtransmission_4
- libtransmission_4.apparmor
- miniupnpc
- particl-core
- pshs
- qodem
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)
- transmission_4
- transmission_4-gtk
- transmission_4-gtk.apparmor
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt.apparmor (transmission_4-qt5.apparmor)
- transmission_4-qt6
- transmission_4-qt6.apparmor
- transmission_4.apparmor

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- bitcoin-abc
- bitcoind-abc
- dolphin-emu-primehack
- drawpile
- warzone2100
- yaup

  :x: 2 packages failed to build:

- dolphin-emu
- elementsd-simplicity

  :white_check_mark: 34 packages built:

- aerc
- bitcoin
- bitcoind
- bitcoind-knots
- dante
- elements
- elementsd
- groestlcoin
- groestlcoind
- hydrus
- hydrus.doc
- i2pd
- libtransmission_3
- libtransmission_3.apparmor
- libtransmission_4
- libtransmission_4.apparmor
- miniupnpc
- particl-core
- pshs
- qodem
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)
- transmission_4
- transmission_4-gtk
- transmission_4-gtk.apparmor
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt.apparmor (transmission_4-qt5.apparmor)
- transmission_4-qt6
- transmission_4-qt6.apparmor
- transmission_4.apparmor
