From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Sun, 12 May 2024 22:42:32 +0000
Message-ID: <291705.c2106397758@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2106397758
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 291705` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- libretranslate
- libretranslate.dist
- python311Packages.aeppl
- python311Packages.aeppl.dist
- python311Packages.aesara
- python311Packages.aesara.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.treeo
- python311Packages.treeo.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treeo
- python312Packages.treeo.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  2 packages failed to build:

- python311Packages.bambi
- python311Packages.bambi.dist

  92 packages built:

- minari (python311Packages.minari)
- minari.dist (python311Packages.minari.dist)
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.awkward
- python311Packages.awkward.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.correctionlib
- python311Packages.correctionlib.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.islpy
- python311Packages.islpy.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithoutCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithoutCuda.dist)
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.loopy
- python311Packages.loopy.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.nanobind
- python311Packages.nanobind.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python311Packages.pettingzoo
- python311Packages.pettingzoo.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.vector
- python311Packages.vector.dist
- python312Packages.awkward
- python312Packages.awkward.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-build ,python312Packages.jaxlibWithoutCuda)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-build.dist ,python312Packages.jaxlibWithoutCuda.dist)
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
