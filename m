From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Wed, 07 Feb 2024 11:35:17 +0000
Message-ID: <286948.c1931856020@nixpkgs.nixlore.dev>
In-Reply-To: <286948@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#issuecomment-1931856020
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286948` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python311Packages.aeppl
- python311Packages.aeppl.dist
- python311Packages.aesara
- python311Packages.aesara.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.treeo
- python311Packages.treeo.dist

  28 packages failed to build:

- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.awkward
- python311Packages.awkward.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.correctionlib
- python311Packages.correctionlib.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.vector
- python311Packages.vector.dist

  17 packages built:

- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithoutCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithoutCuda.dist)
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
