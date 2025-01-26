From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jax: fix build on Darwin
Date: Sun, 26 Jan 2025 18:15:45 +0000
Message-ID: <376874.c2614535235@nixpkgs.nixlore.dev>
In-Reply-To: <376874@nixpkgs.nixlore.dev>
References: <376874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376874#issuecomment-2614535235
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376874`

---
### `aarch64-darwin`

  :fast_forward: 20 packages marked as broken and skipped:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.treeo
- python312Packages.treeo.dist
- python312Packages.treex
- python312Packages.treex.dist
- python313Packages.treeo
- python313Packages.treeo.dist

  :x: 128 packages failed to build:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist ,beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- gemmi (python312Packages.gemmi)
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- pianotrans
- pianotrans.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.hist
- python312Packages.hist.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.nanobind
- python312Packages.nanobind.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.soxr
- python312Packages.soxr.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- tts
- tts.dist
- voicevox-engine
- voicevox-engine.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 21 packages built:

- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.jax
- python313Packages.jax.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.minari
- python313Packages.minari.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.treescope
- python313Packages.treescope.dist
