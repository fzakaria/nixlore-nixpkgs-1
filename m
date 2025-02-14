From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.optuna: 4.2.0 -> 4.2.1
Date: Fri, 14 Feb 2025 18:12:48 +0000
Message-ID: <382097.c2659976441@nixpkgs.nixlore.dev>
In-Reply-To: <382097@nixpkgs.nixlore.dev>
References: <382097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382097#issuecomment-2659976441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382097`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- piper-train
- piper-train.dist

  :white_check_mark: 44 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- exo
- exo.dist
- pianotrans
- pianotrans.dist
- pitivi
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- supergee
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- piper-train
- piper-train.dist

  :x: 30 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- exo
- exo.dist
- pianotrans
- pianotrans.dist
- pitivi
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- supergee
- tts
- tts.dist

  :white_check_mark: 12 packages built:

- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist

---
### `x86_64-darwin`

  :x: 20 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist

  :white_check_mark: 14 packages built:

- pianotrans
- pianotrans.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- tts
- tts.dist

  :white_check_mark: 36 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- pianotrans
- pianotrans.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
