From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.botorch: disable failing test on aarch64-darwin
Date: Thu, 31 Oct 2024 19:55:54 +0000
Message-ID: <352613.c2450705815@nixpkgs.nixlore.dev>
In-Reply-To: <352613@nixpkgs.nixlore.dev>
References: <352613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352613#issuecomment-2450705815
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352613`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python311Packages.ax-platform
- python311Packages.ax-platform.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python311Packages.ax-platform
- python311Packages.ax-platform.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python311Packages.ax-platform
- python311Packages.ax-platform.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 18 packages built:

- python311Packages.ax-platform
- python311Packages.ax-platform.dist
- python311Packages.botorch
- python311Packages.botorch.dist
- python311Packages.optuna
- python311Packages.optuna.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pyannote-pipeline
- python311Packages.pyannote-pipeline.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.botorch
- python312Packages.botorch.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
