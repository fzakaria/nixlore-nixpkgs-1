From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: remove trailing escape
Date: Mon, 12 May 2025 21:43:57 +0000
Message-ID: <406575.c2874273838@nixpkgs.nixlore.dev>
In-Reply-To: <406575@nixpkgs.nixlore.dev>
References: <406575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406575#issuecomment-2874273838
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406575 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}'`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- catboost
- catboost.dev
- dcgm
- libtensorflow (libtensorflow.python)
- prometheus-dcgm-exporter

  :white_check_mark: 11 packages built:

- cudaPackages_11.cuda_nvcc
- cudaPackages_11.cuda_nvcc.static
- cudaPackages_11.cudatoolkit
- cudaPackages_11.cudnn-frontend
- cudaPackages_11.cudnn-frontend.legacy_samples
- cudaPackages_11.cudnn-frontend.samples
- cudaPackages_11.cudnn-frontend.tests
- cudaPackages_11.nccl
- cudaPackages_11.nccl-tests
- cudaPackages_11.nccl.dev
- cudaPackages_11.saxpy
