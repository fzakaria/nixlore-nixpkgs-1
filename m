From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optuna: 4.2.1 -> 4.3.0
Date: Sat, 10 May 2025 07:44:51 +0000
Message-ID: <404558.c2868610665@nixpkgs.nixlore.dev>
In-Reply-To: <404558@nixpkgs.nixlore.dev>
References: <404558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404558#issuecomment-2868610665
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404558`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- piper-train

  :x: 23 packages failed to build:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- exo
- pianotrans
- pitivi
- python312Packages.librosa
- python312Packages.optuna <https://gist.github.com/natsukium/08c2c706d040f511552e8fd0bbadf81e>
- python312Packages.piano-transcription-inference
- python312Packages.pyannote-audio
- python312Packages.pyannote-pipeline
- python312Packages.resampy
- python312Packages.tinygrad
- python312Packages.torch-audiomentations
- python312Packages.torchcrepe
- python312Packages.torchlibrosa
- whisperx (python312Packages.whisperx)
- supergee
- tts
- whisper-ctranslate2

  :white_check_mark: 11 packages built:

- python313Packages.librosa
- python313Packages.optuna
- python313Packages.piano-transcription-inference
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.resampy
- python313Packages.tinygrad
- python313Packages.torch-audiomentations
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- python313Packages.whisperx

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- piper-train

  :x: 2 packages failed to build:

- whisperx <https://gist.github.com/natsukium/df45396ab9291cd39b4908f7e2ed4e8a> (python312Packages.whisperx)
- python313Packages.whisperx <https://gist.github.com/natsukium/dc4eea80bfec8732e35c84e10c84e2f3>

  :white_check_mark: 28 packages built:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- pianotrans
- pitivi
- python312Packages.librosa
- python312Packages.optuna
- python312Packages.piano-transcription-inference
- python312Packages.pyannote-audio
- python312Packages.pyannote-pipeline
- python312Packages.resampy
- python312Packages.torch-audiomentations
- python312Packages.torchcrepe
- python312Packages.torchlibrosa
- python313Packages.librosa
- python313Packages.optuna
- python313Packages.piano-transcription-inference
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.resampy
- python313Packages.torch-audiomentations
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- supergee
- tts

---
### `x86_64-darwin`

  :x: 18 packages failed to build:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- pianotrans
- python312Packages.librosa
- python312Packages.optuna <https://gist.github.com/natsukium/6be2dfd382447863e4f0076f18a0561e>
- python312Packages.piano-transcription-inference
- python312Packages.pyannote-audio
- python312Packages.pyannote-pipeline
- python312Packages.resampy
- python312Packages.torch-audiomentations
- python312Packages.torchcrepe
- python312Packages.torchlibrosa
- whisperx (python312Packages.whisperx)
- whisper-ctranslate2

  :white_check_mark: 10 packages built:

- python313Packages.librosa
- python313Packages.optuna
- python313Packages.piano-transcription-inference
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.resampy
- python313Packages.torch-audiomentations
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- python313Packages.whisperx

---
### `aarch64-darwin`

  :x: 16 packages failed to build:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- python313Packages.librosa
- python313Packages.optuna <https://gist.github.com/natsukium/a620418bff5c1851cd682cd5e966c1c1>
- python313Packages.piano-transcription-inference
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.resampy
- python313Packages.torch-audiomentations
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- python313Packages.whisperx

  :white_check_mark: 13 packages built:

- pianotrans
- python312Packages.librosa
- python312Packages.optuna
- python312Packages.piano-transcription-inference
- python312Packages.pyannote-audio
- python312Packages.pyannote-pipeline
- python312Packages.resampy
- python312Packages.torch-audiomentations
- python312Packages.torchcrepe
- python312Packages.torchlibrosa
- whisperx (python312Packages.whisperx)
- tts
- whisper-ctranslate2
