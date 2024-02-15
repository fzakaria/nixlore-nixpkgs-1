From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: 2023-09-27 -> 2024-02-15
Date: Thu, 15 Feb 2024 17:42:39 +0000
Message-ID: <288935.c1946731476@nixpkgs.nixlore.dev>
In-Reply-To: <288935@nixpkgs.nixlore.dev>
References: <288935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288935#issuecomment-1946731476
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288935` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python311Packages.treex
- python311Packages.treex.dist

  28 packages failed to build:

- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.gpt-2-simple
- python311Packages.gpt-2-simple.dist
- python311Packages.mhcflurry
- python311Packages.mhcflurry.dist
- python311Packages.n3fit
- python311Packages.n3fit.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python311Packages.trfl
- python311Packages.trfl.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

  33 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- frigate
- gpt2tc
- invidious
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- libsignal-ffi
- libtensorflow (libtensorflow.python)
- mautrix-signal
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.baselines
- python311Packages.baselines.dist
- python311Packages.edward
- python311Packages.edward.dist
- python311Packages.pot
- python311Packages.pot.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.tensorflow (python311Packages.tensorflow-build ,python311Packages.tensorflowWithoutCuda)
- python311Packages.tensorflow.dist (python311Packages.tensorflow-build.dist ,python311Packages.tensorflowWithoutCuda.dist)
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.tflearn
- python311Packages.tflearn.dist
