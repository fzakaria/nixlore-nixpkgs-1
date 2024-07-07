From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312.tensorflow: remove distutils
Date: Sun, 07 Jul 2024 20:57:21 +0000
Message-ID: <325224.c2212574545@nixpkgs.nixlore.dev>
In-Reply-To: <325224@nixpkgs.nixlore.dev>
References: <325224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325224#issuecomment-2212574545
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325224` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.n3fit
- python312Packages.n3fit.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.treex
- python312Packages.treex.dist
- python312Packages.trfl
- python312Packages.trfl.dist

  52 packages failed to build:

- frigate
- gpt2tc
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gpt-2-simple
- python312Packages.gpt-2-simple.dist
- python312Packages.imgcat
- python312Packages.imgcat.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.nanobind
- python312Packages.nanobind.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.tensorflow (python312Packages.tensorflow-build ,python312Packages.tensorflowWithoutCuda)
- python312Packages.tensorflow.dist (python312Packages.tensorflow-build.dist ,python312Packages.tensorflowWithoutCuda.dist)
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tf-keras
- python312Packages.tf-keras.dist
- python312Packages.tflearn
- python312Packages.tflearn.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- witnessme
- witnessme.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

  2 packages built:

- python312Packages.pot
- python312Packages.pot.dist
