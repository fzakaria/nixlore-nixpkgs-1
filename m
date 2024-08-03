From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torchmetrics: 1.4.0.post0 -> 1.4.1 + cleaning
Date: Sat, 03 Aug 2024 11:56:54 +0000
Message-ID: <331968.c2266688823@nixpkgs.nixlore.dev>
In-Reply-To: <331968@nixpkgs.nixlore.dev>
References: <331968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331968#issuecomment-2266688823
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331968` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.finetuning-scheduler
- python311Packages.finetuning-scheduler.dist
- python311Packages.treex
- python311Packages.treex.dist
- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist

  6 packages failed to build:

- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  8 packages built:

- python311Packages.pytorch-lightning
- python311Packages.pytorch-lightning.dist
- python311Packages.torchmetrics
- python311Packages.torchmetrics.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
