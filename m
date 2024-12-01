From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.soxr: fix build on x86_64-darwin
Date: Sun, 01 Dec 2024 19:57:21 +0000
Message-ID: <359901.c2510228160@nixpkgs.nixlore.dev>
In-Reply-To: <359901@nixpkgs.nixlore.dev>
References: <359901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359901#issuecomment-2510228160
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 359901` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- exo
- exo.dist
- piper-train
- piper-train.dist
- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- tts
- tts.dist

  36 packages built:

- pianotrans
- pianotrans.dist
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.librosa
- python311Packages.librosa.dist
- python311Packages.piano-transcription-inference
- python311Packages.piano-transcription-inference.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.soxr
- python311Packages.soxr.dist
- python311Packages.torch-audiomentations
- python311Packages.torch-audiomentations.dist
- python311Packages.torchcrepe
- python311Packages.torchcrepe.dist
- python311Packages.torchlibrosa
- python311Packages.torchlibrosa.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.soxr
- python312Packages.soxr.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
