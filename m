From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Fri, 24 Jan 2025 18:23:57 +0000
Message-ID: <376427.c2613137325@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2613137325
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr --build-args "--option sandbox true" 376427`

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- cyber
- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

  :x: 1 package failed to build:

- cargo-lambda

  :white_check_mark: 26 packages built:

- arocc
- aroccPackages.latest-unwrapped
- aroccStdenv
- cargo-zigbuild
- clipbuzz
- colorstorm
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
- zig
- zig.doc
- zigStdenv
- zig_0_11
- zig_0_11.doc
- zig_0_12
- zig_0_12.doc
- zls
- zon2nix
- ztags
