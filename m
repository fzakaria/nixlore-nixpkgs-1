From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.pyannote-audio: 3.1.1 -> 3.1.2; python312Packages.gpytorch: 1.13 -> 1.14; python312Packages.botorch: 0.12.0 -> 0.13.0: python312Packages.optuna: 4.1.0 -> 4.2.0
Date: Sun, 09 Feb 2025 05:46:20 +0000
Message-ID: <380409.c2646081625@nixpkgs.nixlore.dev>
In-Reply-To: <380409@nixpkgs.nixlore.dev>
References: <380409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380409#issuecomment-2646081625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380409`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- tts
- tts.dist

  :white_check_mark: 52 packages built:

- beets
- beets-unstable
- beets-unstable.dist
- beets-unstable.doc
- beets-unstable.man
- beets.dist
- beets.doc
- beets.man
- pianotrans
- pianotrans.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.botorch
- python312Packages.botorch.dist
- python312Packages.gpytorch
- python312Packages.gpytorch.dist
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
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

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

  :white_check_mark: 28 packages built:

- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.botorch
- python312Packages.botorch.dist
- python312Packages.gpytorch
- python312Packages.gpytorch.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.synergy
- python313Packages.synergy.dist

### `x86_64-darwin`

  :x: 6 packages failed to build:

- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist

  :white_check_mark: 44 packages built:

- beets
- beets-unstable
- beets-unstable.dist
- beets-unstable.doc
- beets-unstable.man
- beets.dist
- beets.doc
- beets.man
- pianotrans
- pianotrans.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.botorch
- python312Packages.botorch.dist
- python312Packages.gpytorch
- python312Packages.gpytorch.dist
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
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.synergy
- python313Packages.synergy.dist
