From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitarray: 2.9.2 -> 3.0.0
Date: Thu, 07 Nov 2024 16:44:35 +0000
Message-ID: <349911.c2462726652@nixpkgs.nixlore.dev>
In-Reply-To: <349911@nixpkgs.nixlore.dev>
References: <349911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349911#issuecomment-2462726652
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 349911`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- opsdroid
- python311Packages.angr
- python311Packages.angrcli
- python311Packages.angrop
- python312Packages.angr
- python312Packages.angrcli
- python312Packages.angrop

  :x: 43 packages failed to build:

- cantoolz
- electrum
- electrum-grs
- electrum-ltc
- esphome
- esptool
- home-assistant-component-tests.airtouch5
- home-assistant-component-tests.edl21
- home-assistant-component-tests.lifx
- ki
- python311Packages.ailment
- python311Packages.aiolifx
- python311Packages.aiolifx-connection
- python311Packages.aiolifx-effects
- python311Packages.aiolifx-themes
- python311Packages.airtouch5py <https://gist.github.com/natsukium/73cd0b94de403001e1369b02cfcb471b>
- python311Packages.bitstring <https://gist.github.com/natsukium/40006aa07367f6c0ffc07b985f12897f>
- python311Packages.cle
- python311Packages.cypherpunkpay
- python311Packages.lxmf
- python311Packages.nomadnet
- python311Packages.pysml
- python311Packages.pyvex
- python311Packages.rns
- python311Packages.sourmash
- python311Packages.spsdk
- python312Packages.ailment
- python312Packages.aiolifx
- python312Packages.aiolifx-connection
- python312Packages.aiolifx-effects
- python312Packages.aiolifx-themes
- python312Packages.airtouch5py <https://gist.github.com/natsukium/5a9cf4fd80e6397d0dbb6852c3f79da0>
- python312Packages.bitstring <https://gist.github.com/natsukium/028765cee9f05ba9b38d6746cd3f6a16>
- python312Packages.cle
- python312Packages.cypherpunkpay
- python312Packages.lxmf
- python312Packages.nomadnet
- python312Packages.pysml
- python312Packages.pyvex
- python312Packages.rns
- python312Packages.sourmash
- python312Packages.spsdk
- resp-app

  :white_check_mark: 20 packages built:

- echidna
- open-webui
- python311Packages.bitarray
- python311Packages.colbert-ai
- python311Packages.eth-account
- python311Packages.pyais
- python311Packages.pybloom-live
- python311Packages.scancode-toolkit
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bitarray
- python312Packages.colbert-ai
- python312Packages.eth-account
- python312Packages.pyais
- python312Packages.pybloom-live
- python312Packages.scancode-toolkit
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- sacad
- tribler

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- open-webui
- opsdroid
- python311Packages.angr
- python311Packages.angrcli
- python311Packages.angrop
- python312Packages.angr
- python312Packages.angrcli
- python312Packages.angrop

  :x: 43 packages failed to build:

- cantoolz
- electrum
- electrum-grs
- electrum-ltc
- esphome
- esptool
- home-assistant-component-tests.airtouch5
- home-assistant-component-tests.edl21
- home-assistant-component-tests.lifx
- ki
- python311Packages.ailment
- python311Packages.aiolifx
- python311Packages.aiolifx-connection
- python311Packages.aiolifx-effects
- python311Packages.aiolifx-themes
- python311Packages.airtouch5py <https://gist.github.com/natsukium/311beb91ada4833a7468d8af2754197b>
- python311Packages.bitstring <https://gist.github.com/natsukium/2aba7e87dee4bff921008dd58c150d2d>
- python311Packages.cle
- python311Packages.cypherpunkpay
- python311Packages.lxmf
- python311Packages.nomadnet
- python311Packages.pysml
- python311Packages.pyvex
- python311Packages.rns
- python311Packages.sourmash
- python311Packages.spsdk
- python312Packages.ailment
- python312Packages.aiolifx
- python312Packages.aiolifx-connection
- python312Packages.aiolifx-effects
- python312Packages.aiolifx-themes
- python312Packages.airtouch5py <https://gist.github.com/natsukium/b86649843ef61481a86b0b3b2f662bd5>
- python312Packages.bitstring <https://gist.github.com/natsukium/5de1c0c40055cbcb66787ba46e0f5ec4>
- python312Packages.cle
- python312Packages.cypherpunkpay
- python312Packages.lxmf
- python312Packages.nomadnet
- python312Packages.pysml
- python312Packages.pyvex
- python312Packages.rns
- python312Packages.sourmash
- python312Packages.spsdk
- resp-app

  :white_check_mark: 19 packages built:

- echidna
- python311Packages.bitarray
- python311Packages.colbert-ai
- python311Packages.eth-account
- python311Packages.pyais
- python311Packages.pybloom-live
- python311Packages.scancode-toolkit
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bitarray
- python312Packages.colbert-ai
- python312Packages.eth-account
- python312Packages.pyais
- python312Packages.pybloom-live
- python312Packages.scancode-toolkit
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- sacad
- tribler

---
### `x86_64-darwin`

  :fast_forward: 11 packages marked as broken and skipped:

- ki
- open-webui
- opsdroid
- python311Packages.angr
- python311Packages.angrcli
- python311Packages.angrop
- python311Packages.scancode-toolkit
- python312Packages.angr
- python312Packages.angrcli
- python312Packages.angrop
- python312Packages.scancode-toolkit

  :x: 40 packages failed to build:

- cantoolz
- electrum
- electrum-grs
- electrum-ltc
- esphome
- esptool
- python311Packages.ailment
- python311Packages.aiolifx
- python311Packages.aiolifx-connection
- python311Packages.aiolifx-effects
- python311Packages.aiolifx-themes
- python311Packages.airtouch5py <https://gist.github.com/natsukium/08612836354bfc2b291478a37bd3dad2>
- python311Packages.bitstring <https://gist.github.com/natsukium/88555ab63a75ad6557183b2ac10a2f1c>
- python311Packages.cle
- python311Packages.cypherpunkpay
- python311Packages.lxmf
- python311Packages.nomadnet
- python311Packages.pyais <https://gist.github.com/natsukium/12cfbd643f9382ff0080263c70132888>
- python311Packages.pysml
- python311Packages.pyvex
- python311Packages.rns
- python311Packages.sourmash
- python311Packages.spsdk
- python312Packages.ailment
- python312Packages.aiolifx
- python312Packages.aiolifx-connection
- python312Packages.aiolifx-effects
- python312Packages.aiolifx-themes
- python312Packages.airtouch5py <https://gist.github.com/natsukium/7c91fb10963b4d40105f7e3c2a89327c>
- python312Packages.bitstring <https://gist.github.com/natsukium/a70d02dc8b944bc6385b2d0bf77c76c2>
- python312Packages.cle
- python312Packages.cypherpunkpay
- python312Packages.lxmf
- python312Packages.nomadnet
- python312Packages.pyais <https://gist.github.com/natsukium/37a8e948b1b2960e4eeb37dadd62d64b>
- python312Packages.pysml
- python312Packages.pyvex
- python312Packages.rns
- python312Packages.sourmash
- python312Packages.spsdk

  :white_check_mark: 14 packages built:

- echidna
- python311Packages.bitarray
- python311Packages.colbert-ai
- python311Packages.eth-account
- python311Packages.pybloom-live
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bitarray
- python312Packages.colbert-ai
- python312Packages.eth-account
- python312Packages.pybloom-live
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- sacad

---
### `aarch64-darwin`

  :fast_forward: 11 packages marked as broken and skipped:

- ki
- open-webui
- opsdroid
- python311Packages.angr
- python311Packages.angrcli
- python311Packages.angrop
- python311Packages.scancode-toolkit
- python312Packages.angr
- python312Packages.angrcli
- python312Packages.angrop
- python312Packages.scancode-toolkit

  :x: 40 packages failed to build:

- cantoolz
- electrum
- electrum-grs
- electrum-ltc
- esphome
- esptool
- python311Packages.ailment
- python311Packages.aiolifx
- python311Packages.aiolifx-connection
- python311Packages.aiolifx-effects
- python311Packages.aiolifx-themes
- python311Packages.airtouch5py <https://gist.github.com/natsukium/55fbd7df43c2cafc4958d65bad7b9d22>
- python311Packages.bitstring <https://gist.github.com/natsukium/d0f040859fbb843ec4d90f678f938f1d>
- python311Packages.cle
- python311Packages.cypherpunkpay
- python311Packages.lxmf
- python311Packages.nomadnet
- python311Packages.pyais <https://gist.github.com/natsukium/f4831d309dfe204709a557218812f56c>
- python311Packages.pysml
- python311Packages.pyvex
- python311Packages.rns
- python311Packages.sourmash
- python311Packages.spsdk
- python312Packages.ailment
- python312Packages.aiolifx
- python312Packages.aiolifx-connection
- python312Packages.aiolifx-effects
- python312Packages.aiolifx-themes
- python312Packages.airtouch5py <https://gist.github.com/natsukium/f7575182fafce8b3b34cf48ed364e60c>
- python312Packages.bitstring <https://gist.github.com/natsukium/c2fa11355a58b5afcd3ad2b8ad9ab47d>
- python312Packages.cle
- python312Packages.cypherpunkpay
- python312Packages.lxmf
- python312Packages.nomadnet
- python312Packages.pyais <https://gist.github.com/natsukium/9ad79f53c171db632f03223165b2387b>
- python312Packages.pysml
- python312Packages.pyvex
- python312Packages.rns
- python312Packages.sourmash
- python312Packages.spsdk

  :white_check_mark: 14 packages built:

- echidna
- python311Packages.bitarray
- python311Packages.colbert-ai
- python311Packages.eth-account
- python311Packages.pybloom-live
- python311Packages.slither-analyzer
- python311Packages.web3
- python312Packages.bitarray
- python312Packages.colbert-ai
- python312Packages.eth-account
- python312Packages.pybloom-live
- slither-analyzer (python312Packages.slither-analyzer)
- python312Packages.web3
- sacad
