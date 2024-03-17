From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.keras-*: normalize pname
Date: Sun, 17 Mar 2024 18:04:06 +0000
Message-ID: <296610.c2002558448@nixpkgs.nixlore.dev>
In-Reply-To: <296610@nixpkgs.nixlore.dev>
References: <296610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296610#issuecomment-2002558448
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296610` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python311Packages.treex
- python311Packages.treex.dist

  58 packages failed to build:

- frigate
- gpt2tc
- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- libtensorflow (libtensorflow.python)
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.baselines
- python311Packages.baselines.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.edward
- python311Packages.edward.dist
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
- python311Packages.pot
- python311Packages.pot.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.tensorflow (python311Packages.tensorflow-build ,python311Packages.tensorflowWithoutCuda)
- python311Packages.tensorflow.dist (python311Packages.tensorflow-build.dist ,python311Packages.tensorflowWithoutCuda.dist)
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python311Packages.tflearn
- python311Packages.tflearn.dist
- python311Packages.trfl
- python311Packages.trfl.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
- tts
- tts.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

  42 packages built:

- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.keras
- python311Packages.keras-applications
- python311Packages.keras-applications.dist
- python311Packages.keras-preprocessing
- python311Packages.keras-preprocessing.dist
- python311Packages.keras.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.tensorflow-bin
- python311Packages.tensorflow-bin.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- python312Packages.keras-applications
- python312Packages.keras-applications.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
