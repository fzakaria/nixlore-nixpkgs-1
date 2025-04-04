From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.*: torch.distributed is now enabled on darwin too
Date: Fri, 04 Apr 2025 14:27:30 +0000
Message-ID: <395602.c2778892146@nixpkgs.nixlore.dev>
In-Reply-To: <395602@nixpkgs.nixlore.dev>
References: <395602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395602#issuecomment-2778892146
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395602`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist

  :x: 6 packages failed to build:

- python313Packages.captum
- python313Packages.captum.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist

  :white_check_mark: 28 packages built:

- python312Packages.captum
- python312Packages.captum.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning.dist
- rclip
- rclip.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
