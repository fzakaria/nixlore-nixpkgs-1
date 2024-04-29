From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ml-dtypes: 0.3.2 -> 0.4.0
Date: Mon, 29 Apr 2024 09:15:13 +0000
Message-ID: <300752.c2082233394@nixpkgs.nixlore.dev>
In-Reply-To: <300752@nixpkgs.nixlore.dev>
References: <300752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300752#issuecomment-2082233394
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300752` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python311Packages.treeo
- python311Packages.treeo.dist
- python311Packages.treex
- python311Packages.treex.dist
- python312Packages.treeo
- python312Packages.treeo.dist
- tts
- tts.dist

  20 packages failed to build:

- python311Packages.aeppl
- python311Packages.aeppl.dist
- python311Packages.aesara
- python311Packages.aesara.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python312Packages.aeppl
- python312Packages.aeppl.dist
- python312Packages.aesara
- python312Packages.aesara.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.nanobind
- python312Packages.nanobind.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  120 packages built:

- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.awkward
- python311Packages.awkward.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.correctionlib
- python311Packages.correctionlib.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithoutCuda)
- python311Packages.jaxlib-bin
- python311Packages.jaxlib-bin.dist
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithoutCuda.dist)
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.ml-dtypes
- python311Packages.ml-dtypes.dist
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
- python311Packages.orbax-checkpoint
- python311Packages.orbax-checkpoint.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.tensorflow-bin
- python311Packages.tensorflow-bin.dist
- python311Packages.tensorstore
- python311Packages.tensorstore.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.vector
- python311Packages.vector.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python312Packages.awkward
- python312Packages.awkward.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-build ,python312Packages.jaxlibWithoutCuda)
- python312Packages.jaxlib-bin
- python312Packages.jaxlib-bin.dist
- python312Packages.jaxlib.dist (python312Packages.jaxlib-build.dist ,python312Packages.jaxlibWithoutCuda.dist)
- python312Packages.jaxlibWithCuda
- python312Packages.jaxlibWithCuda.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.ml-dtypes
- python312Packages.ml-dtypes.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.tensorstore
- python312Packages.tensorstore.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
