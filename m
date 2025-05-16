From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: misc Darwin fixes
Date: Fri, 16 May 2025 07:52:08 +0000
Message-ID: <389137.c2885938353@nixpkgs.nixlore.dev>
In-Reply-To: <389137@nixpkgs.nixlore.dev>
References: <389137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389137#issuecomment-2885938353
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389137`

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- cyber
- findup
- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim
- zig_0_11

  :x: 1 package failed to build:

- dt

  :white_check_mark: 25 packages built:

- arocc (aroccPackages.latest)
- aroccPackages.latest-unwrapped
- aroccStdenv
- bold
- cargo-lambda
- cargo-zigbuild
- clipbuzz
- colorstorm
- flow-control
- glsl_analyzer
- linuxwave
- minizign
- ncdu
- superhtml
- zf
- zig (zig_0_14)
- zig.doc (zig_0_14.doc)
- zigStdenv
- zig_0_12
- zig_0_12.doc
- zig_0_13
- zig_0_13.doc
- zls
- zon2nix
- ztags

Seems much better now!
