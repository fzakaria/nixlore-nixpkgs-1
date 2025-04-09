From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.*: torch.distributed is now enabled on darwin too
Date: Wed, 09 Apr 2025 02:03:11 +0000
Message-ID: <395602.c2788094873@nixpkgs.nixlore.dev>
In-Reply-To: <395602@nixpkgs.nixlore.dev>
References: <395602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395602#issuecomment-2788094873
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395602`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.skorch
- python312Packages.skorch.dist

  :white_check_mark: 12 packages built:

- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist

  :white_check_mark: 20 packages built:

- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
