From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-lightning: 2.3.3 -> 2.4.0
Date: Thu, 15 Aug 2024 21:48:55 +0000
Message-ID: <333415.c2292336994@nixpkgs.nixlore.dev>
In-Reply-To: <333415@nixpkgs.nixlore.dev>
References: <333415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333415#issuecomment-2292336994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333415` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- python311Packages.finetuning-scheduler
- python311Packages.finetuning-scheduler.dist
- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist

  6 packages failed to build:

- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  4 packages built:

- python311Packages.pytorch-lightning
- python311Packages.pytorch-lightning.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
