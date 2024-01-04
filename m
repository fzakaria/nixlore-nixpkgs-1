From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Thu, 04 Jan 2024 08:49:36 +0000
Message-ID: <272838.c1876721022@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-1876721022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272838` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.scikit-tda
- python310Packages.scikit-tda.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.treex
- python310Packages.treex.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.scikit-tda
- python311Packages.scikit-tda.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.treex
- python311Packages.treex.dist

  68 packages failed to build:

- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.baselines
- python310Packages.baselines.dist
- python310Packages.cleanlab
- python310Packages.cleanlab.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.edward
- python310Packages.edward.dist
- python310Packages.flax
- python310Packages.flax.dist
- python310Packages.gpt-2-simple
- python310Packages.gpt-2-simple.dist
- python310Packages.mhcflurry
- python310Packages.mhcflurry.dist
- python310Packages.n3fit
- python310Packages.n3fit.dist
- python310Packages.objax
- python310Packages.objax.dist
- python310Packages.pot
- python310Packages.pot.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.pytensor
- python310Packages.pytensor.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow.dist (python310Packages.tensorflow-build.dist ,python310Packages.tensorflowWithoutCuda.dist)
- python310Packages.tensorflow-probability
- python310Packages.tensorflow-probability.dist
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python310Packages.tflearn
- python310Packages.tflearn.dist
- python310Packages.trfl
- python310Packages.trfl.dist
- python310Packages.umap-learn
- python310Packages.umap-learn.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.gpt-2-simple
- python311Packages.gpt-2-simple.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python311Packages.trfl
- python311Packages.trfl.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist

  26 packages built:

- frigate
- gpt2tc
- libtensorflow (libtensorflow.python)
- python311Packages.baselines
- python311Packages.baselines.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.edward
- python311Packages.edward.dist
- python311Packages.mhcflurry
- python311Packages.mhcflurry.dist
- python311Packages.n3fit
- python311Packages.n3fit.dist
- python311Packages.pot
- python311Packages.pot.dist
- python311Packages.tensorflow (python311Packages.tensorflow-build ,python311Packages.tensorflowWithoutCuda)
- python311Packages.tensorflow.dist (python311Packages.tensorflow-build.dist ,python311Packages.tensorflowWithoutCuda.dist)
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.tflearn
- python311Packages.tflearn.dist
- python311Packages.umap-learn
- python311Packages.umap-learn.dist
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
- wyoming-openwakeword
- wyoming-openwakeword.dist
