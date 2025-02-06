From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.arviz: fix build, python312Packages.numba: skip failing test on aarch64-linux
Date: Thu, 06 Feb 2025 14:25:20 +0000
Message-ID: <379795.c2639973459@nixpkgs.nixlore.dev>
In-Reply-To: <379795@nixpkgs.nixlore.dev>
References: <379795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379795#issuecomment-2639973459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379795`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- khoj
- khoj.dist
- piper-train
- piper-train.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.clifford
- python312Packages.clifford.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python313Packages.clifford
- python313Packages.clifford.dist

  :x: 108 packages failed to build:

- dbx
- dbx.dist
- lacus
- lacus.dist
- molbar (python312Packages.molbar)
- molbar.dist (python312Packages.molbar.dist)
- python312Packages.awkward
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.datashader
- python312Packages.datashader.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gumath
- python312Packages.gumath.dist
- python312Packages.hyppo
- python312Packages.hyppo.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.quaternion
- python312Packages.quaternion.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python312Packages.umap-learn
- python312Packages.umap-learn.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- python313Packages.awkward
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
- python313Packages.datashader
- python313Packages.datashader.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.gumath
- python313Packages.gumath.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.molbar
- python313Packages.molbar.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.quaternion
- python313Packages.quaternion.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist
- python313Packages.umap-learn
- python313Packages.umap-learn.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.ydata-profiling
- python313Packages.ydata-profiling.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 126 packages built:

- backgroundremover
- backgroundremover.dist
- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist ,beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- exo
- exo.dist
- mlflow-server
- mlflow-server.dist
- openai-whisper (python312Packages.openai-whisper)
- openai-whisper.dist (python312Packages.openai-whisper.dist)
- pianotrans
- pianotrans.dist
- pitivi
- python312Packages.apricot-select
- python312Packages.apricot-select.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.cppe
- python312Packages.cppe.dist
- python312Packages.galois
- python312Packages.galois.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.loompy
- python312Packages.loompy.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.numba
- python312Packages.numba-scipy
- python312Packages.numba-scipy.dist
- python312Packages.numba.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.numpy-groupies
- python312Packages.numpy-groupies.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pygmo
- python312Packages.pymatting
- python312Packages.pymatting.dist
- python312Packages.pynndescent
- python312Packages.pynndescent.dist
- python312Packages.pyscf
- python312Packages.pyscf.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shap
- python312Packages.shap.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python312Packages.sparse
- python312Packages.sparse.dist
- python312Packages.stumpy
- python312Packages.stumpy.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.trackpy
- python312Packages.trackpy.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- python313Packages.apricot-select
- python313Packages.apricot-select.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.cppe
- python313Packages.cppe.dist
- python313Packages.galois
- python313Packages.galois.dist
- python313Packages.loompy
- python313Packages.loompy.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.numba
- python313Packages.numba-scipy
- python313Packages.numba-scipy.dist
- python313Packages.numba.dist
- python313Packages.numbaWithCuda
- python313Packages.numbaWithCuda.dist
- python313Packages.numpy-groupies
- python313Packages.numpy-groupies.dist
- python313Packages.openai-whisper
- python313Packages.openai-whisper.dist
- python313Packages.pygmo
- python313Packages.pymatting
- python313Packages.pymatting.dist
- python313Packages.pynndescent
- python313Packages.pynndescent.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist
- python313Packages.sparse
- python313Packages.sparse.dist
- python313Packages.stumpy
- python313Packages.stumpy.dist
- python313Packages.trackpy
- python313Packages.trackpy.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- supergee
- tts
- tts.dist
