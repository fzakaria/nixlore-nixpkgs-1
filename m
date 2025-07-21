From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 21 Jul 2025 13:01:41 +0000
Message-ID: <424368.c3096708048@nixpkgs.nixlore.dev>
In-Reply-To: <424368@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#issuecomment-3096708048
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424368 --package tests.haskell`
Commit: `d3e4f784aa1bb95ad8a13cadc7073e6617658f2f`

---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.helloFromCabalSdist
- tests.haskell.cabalSdist.helloFromCabalSdist.doc (tests.haskell.cabalSdist.helloFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc (tests.haskell.cabalSdist.hercules-ci-cnix-store.doc.doc)
- tests.haskell.cabalSdist.localFromCabalSdist
- tests.haskell.cabalSdist.localFromCabalSdist.doc (tests.haskell.cabalSdist.localFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.haskell.documentationTarball
- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc (tests.haskell.ghcWithPackages.trivial.doc.doc)
- tests.haskell.incremental
- tests.haskell.incremental.doc (tests.haskell.incremental.doc.doc)
- tests.haskell.setBuildTarget
- tests.haskell.shellFor
- tests.haskell.upstreamStackHpackVersion

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.helloFromCabalSdist
- tests.haskell.cabalSdist.helloFromCabalSdist.doc (tests.haskell.cabalSdist.helloFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc (tests.haskell.cabalSdist.hercules-ci-cnix-store.doc.doc)
- tests.haskell.cabalSdist.localFromCabalSdist
- tests.haskell.cabalSdist.localFromCabalSdist.doc (tests.haskell.cabalSdist.localFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.haskell.documentationTarball
- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc (tests.haskell.ghcWithPackages.trivial.doc.doc)
- tests.haskell.incremental
- tests.haskell.incremental.doc (tests.haskell.incremental.doc.doc)
- tests.haskell.setBuildTarget
- tests.haskell.shellFor

---
### `x86_64-darwin`

  :white_check_mark: 18 packages built:

- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.helloFromCabalSdist
- tests.haskell.cabalSdist.helloFromCabalSdist.doc (tests.haskell.cabalSdist.helloFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc (tests.haskell.cabalSdist.hercules-ci-cnix-store.doc.doc)
- tests.haskell.cabalSdist.localFromCabalSdist
- tests.haskell.cabalSdist.localFromCabalSdist.doc (tests.haskell.cabalSdist.localFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.haskell.documentationTarball
- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc (tests.haskell.ghcWithPackages.trivial.doc.doc)
- tests.haskell.incremental
- tests.haskell.incremental.doc (tests.haskell.incremental.doc.doc)
- tests.haskell.setBuildTarget
- tests.haskell.shellFor

---
### `aarch64-darwin`

  :white_check_mark: 18 packages built:

- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.helloFromCabalSdist
- tests.haskell.cabalSdist.helloFromCabalSdist.doc (tests.haskell.cabalSdist.helloFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc (tests.haskell.cabalSdist.hercules-ci-cnix-store.doc.doc)
- tests.haskell.cabalSdist.localFromCabalSdist
- tests.haskell.cabalSdist.localFromCabalSdist.doc (tests.haskell.cabalSdist.localFromCabalSdist.doc.doc)
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.haskell.documentationTarball
- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc (tests.haskell.ghcWithPackages.trivial.doc.doc)
- tests.haskell.incremental
- tests.haskell.incremental.doc (tests.haskell.incremental.doc.doc)
- tests.haskell.setBuildTarget
- tests.haskell.shellFor
