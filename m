From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sat, 21 Dec 2024 21:43:41 +0000
Message-ID: <331011.c2558248083@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#issuecomment-2558248083
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 331011`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- backlight-auto
- blackshades
- colorstorm
- cyber
- dt
- findup
- linuxwave
- pkgsZig.stdenv
- zig_0_10
- zig_0_10.doc
- zig_0_11
- zig_0_11.doc
- zig_0_9
- zig_0_9.doc
- zon2nix

  :white_check_mark: 28 packages built:

- arocc (aroccPackages.latest)
- aroccPackages.latest-unwrapped
- aroccStdenv
- cargo-lambda
- cargo-zigbuild
- clipbuzz
- emacsPackages.zig-mode
- glsl_analyzer
- ly
- mepo
- minizign
- ncdu
- pkgsArocc.stdenv
- poop
- river
- river.man
- rivercarro
- superhtml
- waylock
- wayprompt
- zf
- zig (zig_0_13)
- zig.doc (zig_0_13.doc)
- zigStdenv
- zig_0_12
- zig_0_12.doc
- zls
- ztags
