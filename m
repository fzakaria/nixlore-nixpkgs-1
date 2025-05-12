From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Mon, 12 May 2025 08:23:09 +0000
Message-ID: <399014.c2871403932@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2871403932
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399014 --package stdenv --package util-linux --package hello`
Commit: `8eed8fb1a5041849aa84605604b106f2e79e6a32`

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- util-linux
- util-linux.bin (util-linux.bin.bin, util-linux.bin.debug, util-linux.bin.dev, util-linux.bin.lib, util-linux.bin.login, util-linux.bin.man, util-linux.bin.mount, util-linux.bin.swap)
- util-linux.debug (util-linux.debug.bin, util-linux.debug.debug, util-linux.debug.dev, util-linux.debug.lib, util-linux.debug.login, util-linux.debug.man, util-linux.debug.mount, util-linux.debug.swap)
- util-linux.dev (util-linux.dev.bin, util-linux.dev.debug, util-linux.dev.dev, util-linux.dev.lib, util-linux.dev.login, util-linux.dev.man, util-linux.dev.mount, util-linux.dev.swap)
- util-linux.lib (util-linux.lib.bin, util-linux.lib.debug, util-linux.lib.dev, util-linux.lib.lib, util-linux.lib.login, util-linux.lib.man, util-linux.lib.mount, util-linux.lib.swap)
- util-linux.login (util-linux.login.bin, util-linux.login.debug, util-linux.login.dev, util-linux.login.lib, util-linux.login.login, util-linux.login.man, util-linux.login.mount, util-linux.login.swap)
- util-linux.man (util-linux.man.bin, util-linux.man.debug, util-linux.man.dev, util-linux.man.lib, util-linux.man.login, util-linux.man.man, util-linux.man.mount, util-linux.man.swap)
- util-linux.mount (util-linux.mount.bin, util-linux.mount.debug, util-linux.mount.dev, util-linux.mount.lib, util-linux.mount.login, util-linux.mount.man, util-linux.mount.mount, util-linux.mount.swap)
- util-linux.swap (util-linux.swap.bin, util-linux.swap.debug, util-linux.swap.dev, util-linux.swap.lib, util-linux.swap.login, util-linux.swap.man, util-linux.swap.mount, util-linux.swap.swap)

  :white_check_mark: 2 packages built:

- hello
- stdenv
