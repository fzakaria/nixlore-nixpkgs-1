From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sat, 25 Jan 2025 00:14:54 +0000
Message-ID: <331011.c2613636046@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#issuecomment-2613636046
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 331011`

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- cyber
- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

  :x: 4 packages failed to build:

- colorstorm
- zig_0_10
- zig_0_10.doc
- zig_0_9

  :white_check_mark: 26 packages built:

- arocc (aroccPackages.latest)
- aroccPackages.latest-unwrapped
- aroccStdenv
- cargo-lambda
- cargo-zigbuild
- clipbuzz
- dt
- emacsPackages.zig-mode
- findup
- flow-editor
- glsl_analyzer
- linuxwave
- minizign
- ncdu
- superhtml
- zf
- zig (zig_0_13)
- zig.doc (zig_0_13.doc)
- zigStdenv
- zig_0_11
- zig_0_11.doc
- zig_0_12
- zig_0_12.doc
- zls
- zon2nix
- ztags

---

(all failed packages would be addressed by #376540)
