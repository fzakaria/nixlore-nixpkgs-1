From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2025-04-14 -> 2025-04-21
Date: Thu, 24 Apr 2025 07:40:50 +0000
Message-ID: <401330.r2790074911@nixpkgs.nixlore.dev>
In-Reply-To: <401330@nixpkgs.nixlore.dev>
References: <401330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401330#pullrequestreview-2790074911
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works for neovim/coc.nvim.

There is indeed no change on Cargo.lock/cargoHash.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401330`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- ra-multiplex
- rust-analyzer
- rust-analyzer-unwrapped
- vimPlugins.YouCompleteMe
- vscode-extensions.rust-lang.rust-analyzer
- ycmd

Reviewed-by: oxalica <oxalica@users.noreply.github.com>
