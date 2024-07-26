From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.7.4 -> 1.8.0
Date: Fri, 26 Jul 2024 13:44:09 +0000
Message-ID: <313192.c2252797563@nixpkgs.nixlore.dev>
In-Reply-To: <313192@nixpkgs.nixlore.dev>
References: <313192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313192#issuecomment-2252797563
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313192` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- faissWithCuda
- faissWithCuda.demos
- python312Packages.txtai
- python312Packages.txtai.dist

  17 packages failed to build:

- faiss (python312Packages.faiss)
- faiss.demos (python312Packages.faiss.demos)
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.faiss
- python311Packages.faiss.demos
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- sqlite-vss
