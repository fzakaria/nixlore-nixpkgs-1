From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.20 -> 0.4.21
Date: Tue, 05 Dec 2023 10:51:42 +0000
Message-ID: <272227.c1840504671@nixpkgs.nixlore.dev>
In-Reply-To: <272227@nixpkgs.nixlore.dev>
References: <272227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272227#issuecomment-1840504671
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272227` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- python310Packages.aeppl
- python310Packages.aeppl.dist
- python310Packages.aesara
- python310Packages.aesara.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.pytensor
- python310Packages.pytensor.dist
- python310Packages.treeo
- python310Packages.treeo.dist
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

  50 packages failed to build:

- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.awkward
- python310Packages.awkward.dist
- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.coffea
- python310Packages.coffea.dist
- python310Packages.correctionlib
- python310Packages.correctionlib.dist
- python310Packages.dask-awkward
- python310Packages.dask-awkward.dist
- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python310Packages.mplhep
- python310Packages.mplhep.dist
- python310Packages.objax
- python310Packages.objax.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.uproot
- python310Packages.uproot.dist
- python310Packages.vector
- python310Packages.vector.dist
- python311Packages.arviz
- python311Packages.arviz.dist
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
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.vector
- python311Packages.vector.dist

  50 packages built:

- python310Packages.augmax
- python310Packages.augmax.dist
- python310Packages.chex
- python310Packages.chex.dist
- python310Packages.dm-haiku
- python310Packages.dm-haiku.dist
- python310Packages.dm-haiku.testsout
- python310Packages.equinox
- python310Packages.equinox.dist
- python310Packages.gymnasium
- python310Packages.gymnasium.dist
- python310Packages.jax
- python310Packages.jax.dist
- python310Packages.jaxlib (python310Packages.jaxlib-build ,python310Packages.jaxlibWithoutCuda)
- python310Packages.jaxlib.dist (python310Packages.jaxlib-build.dist ,python310Packages.jaxlibWithoutCuda.dist)
- python310Packages.jmp
- python310Packages.jmp.dist
- python310Packages.numpyro
- python310Packages.numpyro.dist
- python310Packages.optax
- python310Packages.optax.dist
- python310Packages.optax.testsout
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.dm-haiku.testsout
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithoutCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithoutCuda.dist)
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python311Packages.skrl
- python311Packages.skrl.dist
