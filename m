From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secp256k1: 0.5.1 -> 0.6.0
Date: Sat, 23 Nov 2024 03:24:18 +0000
Message-ID: <354528.c2495269285@nixpkgs.nixlore.dev>
In-Reply-To: <354528@nixpkgs.nixlore.dev>
References: <354528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354528#issuecomment-2495269285
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354528`

---
### `x86_64-linux`

  :x: 25 packages failed to build:

- echidna
- electron-cash <https://gist.github.com/natsukium/9afbaca83d3dc28e5e1377463b544cf6>
- electrum
- electrum-grs
- electrum-ltc <https://gist.github.com/natsukium/7f88d9d859c4397fd784deaf92a9dcda>
- glow-lang <https://gist.github.com/natsukium/51a822cea6943d3ca26d13031359c9a8>
- python311Packages.bip-utils
- python311Packages.bip32
- python311Packages.coincurve <https://gist.github.com/natsukium/7ef698bd10349ed906bacea5b4d06134>
- python311Packages.eth-account
- python311Packages.eth-keyfile
- python311Packages.eth-keys
- python311Packages.ledger-bitcoin
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bip-utils
- python312Packages.bip32
- python312Packages.coincurve <https://gist.github.com/natsukium/4da67c064130298aacbe8d96b2c7796a>
- python312Packages.eth-account
- python312Packages.eth-keyfile
- python312Packages.eth-keys
- python312Packages.ledger-bitcoin
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- zeronet-conservancy

  :white_check_mark: 27 packages built:

- emiluaPlugins.secp256k1
- haskellPackages.haskoin-core
- haskellPackages.haskoin-core.doc
- haskellPackages.haskoin-store-data
- haskellPackages.haskoin-store-data.doc
- haskellPackages.hevm
- haskellPackages.secp256k1-haskell
- haskellPackages.secp256k1-haskell.doc
- jami
- libbitcoin
- libbitcoin-client
- libbitcoin-explorer
- libbitcoin-network
- libbitcoin-protocol
- opshin
- python311Packages.pluthon
- python311Packages.python-secp256k1-cardano
- python311Packages.secp256k1
- python311Packages.uplc
- python312Packages.pluthon
- python312Packages.python-secp256k1-cardano
- python312Packages.secp256k1
- python312Packages.uplc
- secp256k1
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1
- ton
- ton.dev

---
### `aarch64-linux`

  :x: 25 packages failed to build:

- echidna
- electron-cash <https://gist.github.com/natsukium/a6f290323cbb9207566620eae24d3fc3>
- electrum
- electrum-grs
- electrum-ltc <https://gist.github.com/natsukium/54ecbcc6da88fe1f1a701dd1f199ddba>
- glow-lang <https://gist.github.com/natsukium/27540f2f727273bffccde0332a80d7f1>
- python311Packages.bip-utils
- python311Packages.bip32
- python311Packages.coincurve <https://gist.github.com/natsukium/1f50931a916e2e933c799fe88ca7ac60>
- python311Packages.eth-account
- python311Packages.eth-keyfile
- python311Packages.eth-keys
- python311Packages.ledger-bitcoin
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bip-utils
- python312Packages.bip32
- python312Packages.coincurve <https://gist.github.com/natsukium/76765debc5f366c595ed7d748cec6437>
- python312Packages.eth-account
- python312Packages.eth-keyfile
- python312Packages.eth-keys
- python312Packages.ledger-bitcoin
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- zeronet-conservancy

  :white_check_mark: 27 packages built:

- emiluaPlugins.secp256k1
- haskellPackages.haskoin-core
- haskellPackages.haskoin-core.doc
- haskellPackages.haskoin-store-data
- haskellPackages.haskoin-store-data.doc
- haskellPackages.hevm
- haskellPackages.secp256k1-haskell
- haskellPackages.secp256k1-haskell.doc
- jami
- libbitcoin
- libbitcoin-client
- libbitcoin-explorer
- libbitcoin-network
- libbitcoin-protocol
- opshin
- python311Packages.pluthon
- python311Packages.python-secp256k1-cardano
- python311Packages.secp256k1
- python311Packages.uplc
- python312Packages.pluthon
- python312Packages.python-secp256k1-cardano
- python312Packages.secp256k1
- python312Packages.uplc
- secp256k1
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1
- ton
- ton.dev

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- ton
- ton.dev

  :x: 26 packages failed to build:

- echidna
- electron-cash <https://gist.github.com/natsukium/f977996e6be0a1e9c7faa8714a86b7fc>
- electrum
- electrum-grs
- electrum-ltc <https://gist.github.com/natsukium/218ac691ef0f1c3fd9b1f62842308c25>
- glow-lang <https://gist.github.com/natsukium/742bc862cb0d2fb0a112fa5244f4284a>
- haskellPackages.hevm <https://gist.github.com/natsukium/aabf845ade68629687893c62822020e0>
- python311Packages.bip-utils
- python311Packages.bip32
- python311Packages.coincurve <https://gist.github.com/natsukium/a632a6b45128050ccaca1f8ea77bf44b>
- python311Packages.eth-account
- python311Packages.eth-keyfile
- python311Packages.eth-keys
- python311Packages.ledger-bitcoin
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bip-utils
- python312Packages.bip32
- python312Packages.coincurve <https://gist.github.com/natsukium/9e6c0dadd947a47d1eb4d397ef636ad2>
- python312Packages.eth-account
- python312Packages.eth-keyfile
- python312Packages.eth-keys
- python312Packages.ledger-bitcoin
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- zeronet-conservancy

  :white_check_mark: 22 packages built:

- haskellPackages.haskoin-core
- haskellPackages.haskoin-core.doc
- haskellPackages.haskoin-store-data
- haskellPackages.haskoin-store-data.doc
- haskellPackages.secp256k1-haskell
- haskellPackages.secp256k1-haskell.doc
- libbitcoin
- libbitcoin-client
- libbitcoin-explorer
- libbitcoin-network
- libbitcoin-protocol
- opshin
- python311Packages.pluthon
- python311Packages.python-secp256k1-cardano
- python311Packages.secp256k1
- python311Packages.uplc
- python312Packages.pluthon
- python312Packages.python-secp256k1-cardano
- python312Packages.secp256k1
- python312Packages.uplc
- secp256k1
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- ton
- ton.dev

  :x: 25 packages failed to build:

- echidna
- electron-cash <https://gist.github.com/natsukium/2961ee3f17af4667f57a65d3adb6c624>
- electrum
- electrum-grs
- electrum-ltc <https://gist.github.com/natsukium/fda3f49367e0fb6649da7be84b06e6e5>
- glow-lang <https://gist.github.com/natsukium/73212032c23aa6e2522fa0b2cae39c7e>
- python311Packages.bip-utils
- python311Packages.bip32
- python311Packages.coincurve <https://gist.github.com/natsukium/bdcaceee0a1dd5dcc238a0f7afbfc5e0>
- python311Packages.eth-account
- python311Packages.eth-keyfile
- python311Packages.eth-keys
- python311Packages.ledger-bitcoin
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bip-utils
- python312Packages.bip32
- python312Packages.coincurve <https://gist.github.com/natsukium/49acb469b9e2433944912dcf5513af4c>
- python312Packages.eth-account
- python312Packages.eth-keyfile
- python312Packages.eth-keys
- python312Packages.ledger-bitcoin
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- zeronet-conservancy

  :white_check_mark: 23 packages built:

- haskellPackages.haskoin-core
- haskellPackages.haskoin-core.doc
- haskellPackages.haskoin-store-data
- haskellPackages.haskoin-store-data.doc
- haskellPackages.hevm
- haskellPackages.secp256k1-haskell
- haskellPackages.secp256k1-haskell.doc
- libbitcoin
- libbitcoin-client
- libbitcoin-explorer
- libbitcoin-network
- libbitcoin-protocol
- opshin
- python311Packages.pluthon
- python311Packages.python-secp256k1-cardano
- python311Packages.secp256k1
- python311Packages.uplc
- python312Packages.pluthon
- python312Packages.python-secp256k1-cardano
- python312Packages.secp256k1
- python312Packages.uplc
- secp256k1
- tests.pkg-config.defaultPkgConfigPackages.libsecp256k1
