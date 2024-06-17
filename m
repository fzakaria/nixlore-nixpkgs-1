From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: refactor buildPhase and installPhase
Date: Mon, 17 Jun 2024 04:54:31 +0000
Message-ID: <320419.c2172236924@nixpkgs.nixlore.dev>
In-Reply-To: <320419@nixpkgs.nixlore.dev>
References: <320419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320419#issuecomment-2172236924
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320419` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.txtai
- python312Packages.txtai.dist

  4 packages failed to build:

- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist

  17 packages built:

- faiss (python311Packages.faiss)
- faiss.demos (python311Packages.faiss.demos)
- faissWithCuda
- faissWithCuda.demos
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.faiss
- python312Packages.faiss.demos
- sqlite-vss
- whisper-ctranslate2
- whisper-ctranslate2.dist

hydra-check --channel master --short python312Packages.pytorch-metric-learning python312Packages.autofaiss
```
Build Status for python312Packages.pytorch-metric-learning.x86_64-linux on master
✖ (Failed) python3.12-pytorch-metric-learning-2.5.0 from 2024-06-13 - https://hydra.nixos.org/build/262797425
Build Status for python312Packages.autofaiss.x86_64-linux on master
✖ (Failed) python3.12-autofaiss-2.17.0 from 2024-06-14 - https://hydra.nixos.org/build/263156281
```
