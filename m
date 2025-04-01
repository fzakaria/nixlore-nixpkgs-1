From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cstruct: 6.0 -> 6.1
Date: Tue, 01 Apr 2025 10:50:58 +0000
Message-ID: <395031.c2768962937@nixpkgs.nixlore.dev>
In-Reply-To: <395031@nixpkgs.nixlore.dev>
References: <395031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395031#issuecomment-2768962937
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change from 6.0 to 6.1 is effectively a two line fix (excluding comments, tests, docs and Makefile).
See <https://github.com/andreax79/python-cstruct/compare/v6.0...v6.1>.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395031`

---
### `aarch64-darwin`

  :white_check_mark: 15 packages built:

- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts
- igvm-tooling
- igvm-tooling.dist
- jefferson
- jefferson.dist
- python312Packages.cstruct
- python312Packages.cstruct.dist
- python313Packages.cstruct
- python313Packages.cstruct.dist
- unblob
- unblob.dist
