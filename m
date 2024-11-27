From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.soxr: fix build on x86_64-darwin
Date: Wed, 27 Nov 2024 12:22:05 +0000
Message-ID: <359539.c2503738857@nixpkgs.nixlore.dev>
In-Reply-To: <359539@nixpkgs.nixlore.dev>
References: <359539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359539#issuecomment-2503738857
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 359539`

---
### `x86_64-linux`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- tts
- tts.dist

  :x: 12 packages failed to build:

- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 24 packages built:

- pianotrans
- pianotrans.dist
- python311Packages.librosa
- python311Packages.librosa.dist
- python311Packages.piano-transcription-inference
- python311Packages.piano-transcription-inference.dist
- python311Packages.soxr
- python311Packages.soxr.dist
- python311Packages.torch-audiomentations
- python311Packages.torch-audiomentations.dist
- python311Packages.torchcrepe
- python311Packages.torchcrepe.dist
- python311Packages.torchlibrosa
- python311Packages.torchlibrosa.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.soxr
- python312Packages.soxr.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist

  :white_check_mark: 18 packages built:

- pianotrans
- pianotrans.dist
- python311Packages.librosa
- python311Packages.librosa.dist
- python311Packages.piano-transcription-inference
- python311Packages.piano-transcription-inference.dist
- python311Packages.soxr
- python311Packages.soxr.dist
- python311Packages.torchlibrosa
- python311Packages.torchlibrosa.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.soxr
- python312Packages.soxr.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
