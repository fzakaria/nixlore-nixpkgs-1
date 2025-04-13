From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda_gdb: remove python39 related files
Date: Sun, 13 Apr 2025 07:25:17 +0000
Message-ID: <398268.c2799839088@nixpkgs.nixlore.dev>
In-Reply-To: <398268@nixpkgs.nixlore.dev>
References: <398268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398268#issuecomment-2799839088
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398268`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- colmapWithCuda

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 14 packages built:

- cudaPackages.cuda_gdb
- cudaPackages.cuda_gdb.bin
- cudatoolkit (cudaPackages.cudatoolkit)
- nvtopPackages.full
- nvtopPackages.nvidia
- opensplatWithCuda
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist
- truecrack-cuda
- xgboostWithCuda
