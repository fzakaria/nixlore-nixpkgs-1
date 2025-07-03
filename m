From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] haskell.compiler.ghc902Binary: fix (system) libffi header discovery
Date: Thu, 03 Jul 2025 07:24:54 +0000
Message-ID: <421836.c3031175736@nixpkgs.nixlore.dev>
In-Reply-To: <421836@nixpkgs.nixlore.dev>
References: <421836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421836#issuecomment-3031175736
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421836`
Commit: `3d36014d7c614592447a42fb26e42f0de7108a67`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- haskell.packages.ghc94.haskell-language-server

  :white_check_mark: 10 packages built:

- elmPackages.elm-format
- haskell.compiler.ghc902Binary
- haskell.compiler.ghc94 (haskell.compiler.ghc948)
- haskell.compiler.ghc94.doc (haskell.compiler.ghc948.doc)
- haskell.compiler.ghc947
- haskell.compiler.ghc947.doc
- haskell.compiler.native-bignum.ghc94 (haskell.compiler.native-bignum.ghc948)
- haskell.compiler.native-bignum.ghc94.doc (haskell.compiler.native-bignum.ghc948.doc)
- haskell.compiler.native-bignum.ghc947
- haskell.compiler.native-bignum.ghc947.doc

---

Couldn't build HLS, because of a sandbox issue down the dependency chain, not a blocker.
