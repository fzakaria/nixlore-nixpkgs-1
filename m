From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: haskell.compiler.ghc<X><Y><Z> for GHC X.Y.Z (latest major versions)
Date: Fri, 29 Mar 2024 21:04:27 +0000
Message-ID: <300085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300085
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: https://github.com/commercialhaskell/stack/issues/6536

https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=haskell.compiler.ghc

already provides `haskell.compiler.ghc<X><Y><Z>` for many recent versions of GHC X.Y.Z but, apparently systematically, not the most recent version of GHC in the GHC X.Y series.

For example:

GHC 9.4.8: Missing (but `haskell.compiler.94` exists)
GHC 9.4.7: `haskell.compiler.ghc947`
GHC 9.4.6: `haskell.compiler.ghc946`
GHC 9.4.5: `haskell.compiler.ghc945`
GHC 9.4.4 and earlier: missing (but that is understandable)

Stack can use only GHC versions that are in the Nix package repository, and assumes that GHC X.Y.Z is available as `haskell.compiler.ghc<X><Y><Z>`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300085
