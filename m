From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove obsolete aligned allocation workarounds
Date: Sun, 05 Jan 2025 20:29:18 +0000
Message-ID: <370749.c2571742342@nixpkgs.nixlore.dev>
In-Reply-To: <370749@nixpkgs.nixlore.dev>
References: <370749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370749#issuecomment-2571742342
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370749`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- cinny
- cinny-desktop
- cinny-unwrapped
- sortmerna

  :x: 20 packages failed to build:

- hepmc3
- herwig
- ligo
- mailpit
- matrix-authentication-service
- ns-3
- p2pool
- python312Packages.halide
- python312Packages.hepmc3
- rivet (python312Packages.rivet)
- python313Packages.halide
- python313Packages.hepmc3
- python313Packages.rivet
- root
- sherpa
- spades
- thepeg
- xfitter
- yoda-with-root
- zeek

  :white_check_mark: 47 packages built:

- blockbook
- blockstream-electrs
- caf
- chickenPackages_5.chickenEggs.rocksdb
- conduwuit
- electrs
- fulcrum
- grafana
- halide
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-haskell-jprupp.doc
- haskellPackages.rocksdb-haskell.doc
- haskellPackages.rocksdb-query
- haskellPackages.rocksdb-query.doc
- lief
- lief.py (python312Packages.lief ,python312Packages.lief.py)
- luaformatter
- matrix-conduit
- mold
- mold-wrapped
- naja
- naja.dev
- naja.lib
- polkadot
- python312Packages.zeek (python312Packages.zeek.py)
- python313Packages.lief (python313Packages.lief.py)
- python313Packages.zeek (python313Packages.zeek.py)
- qdrant
- rocksdb
- rocksdb.tools
- rocksdb_6_23
- rocksdb_6_23.tools
- rocksdb_7_10
- rocksdb_7_10.tools
- rocksdb_8_11
- rocksdb_8_11.tools
- rocksdb_8_3
- rocksdb_8_3.tools
- solana-cli
- sonic-server
- stalwart-mail
- surrealdb
- trueseeing
- trueseeing.dist
- ueberzugpp
- ytfzf

According to `hydra-check`, all of the failures are already present on `master` except for `mailpit`, which the community builder fails to build in the same way even on `master`, even with the sandbox off. Go figure.
