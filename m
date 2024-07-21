From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{ax,botorch}: relax version requirements
Date: Sun, 21 Jul 2024 03:13:10 +0000
Message-ID: <328732.c2241411726@nixpkgs.nixlore.dev>
In-Reply-To: <328732@nixpkgs.nixlore.dev>
References: <328732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328732#issuecomment-2241411726
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 328732` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  6 packages failed to build:

- python311Packages.ax
- python311Packages.ax.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist

  10 packages built:

- python311Packages.botorch
- python311Packages.botorch.dist
- python311Packages.optuna
- python311Packages.optuna.dist
- python311Packages.pyannote-pipeline
- python311Packages.pyannote-pipeline.dist
- python312Packages.ax
- python312Packages.ax.dist
- python312Packages.botorch
- python312Packages.botorch.dist
