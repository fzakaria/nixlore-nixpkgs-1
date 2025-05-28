From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Wed, 28 May 2025 07:49:10 +0000
Message-ID: <410674.c2915324463@nixpkgs.nixlore.dev>
In-Reply-To: <410674@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#issuecomment-2915324463
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410674`

---
### `aarch64-darwin`

  :x: 26 packages failed to build:

- elmPackages.elm-coverage
- elmPackages.elm-format
- elmPackages.elm-instrument
- elmPackages.elm-verify-examples
- elmPackages.elmi-to-json
- haskell.compiler.ghc810 (haskell.compiler.ghc8107)
- haskell.compiler.ghc810.doc (haskell.compiler.ghc8107.doc)
- haskell.compiler.ghc90 (haskell.compiler.ghc902)
- haskell.compiler.ghc90.doc (haskell.compiler.ghc902.doc)
- haskell.compiler.ghc92 (haskell.compiler.ghc928)
- haskell.compiler.ghc92.doc (haskell.compiler.ghc928.doc)
- haskell.compiler.ghc94 (haskell.compiler.ghc948)
- haskell.compiler.ghc94.doc (haskell.compiler.ghc948.doc)
- haskell.compiler.ghc947
- haskell.compiler.ghc947.doc
- haskell.compiler.integer-simple.ghc810 (haskell.compiler.integer-simple.ghc8107)
- haskell.compiler.integer-simple.ghc810.doc (haskell.compiler.integer-simple.ghc8107.doc)
- haskell.compiler.native-bignum.ghc90 (haskell.compiler.native-bignum.ghc902)
- haskell.compiler.native-bignum.ghc90.doc (haskell.compiler.native-bignum.ghc902.doc)
- haskell.compiler.native-bignum.ghc92 (haskell.compiler.native-bignum.ghc928)
- haskell.compiler.native-bignum.ghc92.doc (haskell.compiler.native-bignum.ghc928.doc)
- haskell.compiler.native-bignum.ghc94 (haskell.compiler.native-bignum.ghc948)
- haskell.compiler.native-bignum.ghc94.doc (haskell.compiler.native-bignum.ghc948.doc)
- haskell.compiler.native-bignum.ghc947
- haskell.compiler.native-bignum.ghc947.doc
- haskell.packages.ghc94.haskell-language-server

  :white_check_mark: 7 packages built:

- bun
- gleam
- haskell.compiler.ghc8107Binary
- helix-gpt
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix
