From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Sat, 04 Jan 2025 23:45:37 +0000
Message-ID: <365718.c2571441750@nixpkgs.nixlore.dev>
In-Reply-To: <365718@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#issuecomment-2571441750
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only see the targets `dist_cuda_v11` and `dist_cuda_v12`, no `dist_cuda`. But I can verify that, even on a rebased 8bf5d835cb12e25fea38c13774bc79ad82677649 (always using `make dist`), `ollama-rocm` compiled a lot of ROCm stuff (and `ollama-cuda` did the same for CUDA).
