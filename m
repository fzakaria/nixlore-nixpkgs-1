From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Wed, 26 Mar 2025 15:54:47 +0000
Message-ID: <392544.c2754922496@nixpkgs.nixlore.dev>
In-Reply-To: <392544@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#issuecomment-2754922496
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392544`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- stellarium

  :x: 11 packages failed to build:

- haskellPackages.hmatrix-nlopt
- haskellPackages.hmatrix-nlopt.doc
- haskellPackages.nlopt-haskell
- haskellPackages.nlopt-haskell.doc
- openturns
- python312Packages.openturns
- python313Packages.openturns
- sageWithDoc
- shogun
- shogun.dev
- shogun.doc

  :white_check_mark: 14 packages built:

- libnest2d
- nlopt
- nlopt.dev
- pagmo2
- python312Packages.nlopt (python313Packages.nlopt)
- python312Packages.nlopt.dev (python313Packages.nlopt.dev)
- python312Packages.pygmo
- python312Packages.rpy2
- python312Packages.rpy2.dist
- python313Packages.pygmo
- python313Packages.rpy2
- python313Packages.rpy2.dist
- resorter
- sage
