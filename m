From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tensorflow: rename generated wheel from tensorflow_cpu to tensorflow
Date: Thu, 28 Nov 2024 10:46:08 +0000
Message-ID: <359605.c2505812436@nixpkgs.nixlore.dev>
In-Reply-To: <359605@nixpkgs.nixlore.dev>
References: <359605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359605#issuecomment-2505812436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 359605`

---
### `x86_64-linux`

  :fast_forward: 28 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python311Packages.treex
- python311Packages.treex.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.treex
- python312Packages.treex.dist
- tts
- tts.dist

  :x: 34 packages failed to build:

- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.deepface
- python311Packages.deepface.dist
- python311Packages.mhcflurry
- python311Packages.mhcflurry.dist
- python311Packages.mtcnn
- python311Packages.mtcnn.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.retinaface
- python311Packages.retinaface.dist
- python311Packages.tf-keras
- python311Packages.tf-keras.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.imgcat
- python312Packages.imgcat.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.tf-keras
- python312Packages.tf-keras.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- witnessme
- witnessme.dist

  :white_check_mark: 219 packages built:

- beets
- beets-unstable
- beets-unstable.dist
- beets-unstable.doc
- beets-unstable.man
- beets.dist
- beets.doc
- beets.man
- exo
- exo.dist
- frigate
- gpt2tc
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- pianotrans
- pianotrans.dist
- pitivi
- python311Packages.ale-py
- python311Packages.ale-py.dist
- python311Packages.atomman
- python311Packages.atomman.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.baselines
- python311Packages.baselines.dist
- python311Packages.boost-histogram
- python311Packages.boost-histogram.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.dask-histogram
- python311Packages.dask-histogram.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.edward
- python311Packages.edward.dist
- python311Packages.evosax
- python311Packages.evosax.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.gpt-2-simple
- python311Packages.gpt-2-simple.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.hist
- python311Packages.hist.dist
- python311Packages.imgcat
- python311Packages.imgcat.dist
- python311Packages.islpy
- python311Packages.islpy.dist
- python311Packages.keras
- python311Packages.keras.dist
- python311Packages.librosa
- python311Packages.librosa.dist
- python311Packages.loopy
- python311Packages.loopy.dist
- python311Packages.manifold3d
- python311Packages.manifold3d.dist
- python311Packages.minari
- python311Packages.minari.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.nanobind
- python311Packages.nanobind.dist
- python311Packages.oryx
- python311Packages.oryx.dist
- python311Packages.pettingzoo
- python311Packages.pettingzoo.dist
- python311Packages.phonopy
- python311Packages.phonopy.dist
- python311Packages.piano-transcription-inference
- python311Packages.piano-transcription-inference.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pyopencl
- python311Packages.pyopencl.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.reikna
- python311Packages.reikna.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.soxr
- python311Packages.soxr.dist
- python311Packages.stable-baselines3
- python311Packages.stable-baselines3.dist
- python311Packages.sumo
- python311Packages.sumo.dist
- python311Packages.tensorflow (python311Packages.tensorflow-bin ,python311Packages.tensorflowWithoutCuda)
- python311Packages.tensorflow.dist (python311Packages.tensorflow-bin.dist ,python311Packages.tensorflowWithoutCuda.dist)
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.tflearn
- python311Packages.tflearn.dist
- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python311Packages.torch-audiomentations
- python311Packages.torch-audiomentations.dist
- python311Packages.torchcrepe
- python311Packages.torchcrepe.dist
- python311Packages.torchlibrosa
- python311Packages.torchlibrosa.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python311Packages.vector
- python311Packages.vector.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gpt-2-simple
- python312Packages.gpt-2-simple.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.hist
- python312Packages.hist.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.nanobind
- python312Packages.nanobind.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.soxr
- python312Packages.soxr.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tensorflow (python312Packages.tensorflow-bin ,python312Packages.tensorflowWithoutCuda)
- python312Packages.tensorflow.dist (python312Packages.tensorflow-bin.dist ,python312Packages.tensorflowWithoutCuda.dist)
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tflearn
- python312Packages.tflearn.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---
### `aarch64-linux`

---
### `x86_64-darwin`

---
### `aarch64-darwin`
