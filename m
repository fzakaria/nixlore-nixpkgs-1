From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitterentropy: switch to cmake build, darwin support, `with lib;` cleanup, RFC format
Date: Fri, 08 Nov 2024 15:36:21 +0000
Message-ID: <354238.c2465061375@nixpkgs.nixlore.dev>
In-Reply-To: <354238@nixpkgs.nixlore.dev>
References: <354238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354238#issuecomment-2465061375
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipped rng-tools, kept just hanging on aarch64-linux checkPhase since i have to build it with binfmt.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354238`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- botan3
- botan3.bin
- botan3.dev
- botan3.doc
- botan3.man
- corectrl
- emiluaPlugins.botan
- esdm
- jitterentropy
- jitterentropy.dev
- keepassxc
- rehex
- rnp
- rnp.dev
- rnp.lib

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- botan3
- botan3.bin
- botan3.dev
- botan3.doc
- botan3.man
- corectrl
- emiluaPlugins.botan
- esdm
- jitterentropy
- jitterentropy.dev
- keepassxc
- rehex
- rnp
- rnp.dev
- rnp.lib

---
### `x86_64-darwin`

  :white_check_mark: 12 packages built:

- botan3
- botan3.bin
- botan3.dev
- botan3.doc
- botan3.man
- jitterentropy
- jitterentropy.dev
- keepassxc
- rehex
- rnp
- rnp.dev
- rnp.lib

---
### `aarch64-darwin`

  :white_check_mark: 12 packages built:

- botan3
- botan3.bin
- botan3.dev
- botan3.doc
- botan3.man
- jitterentropy
- jitterentropy.dev
- keepassxc
- rehex
- rnp
- rnp.dev
- rnp.lib
