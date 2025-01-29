From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.tensile: bypass warning from cc-wrapper
Date: Wed, 29 Jan 2025 08:40:18 +0000
Message-ID: <377629.c2620999089@nixpkgs.nixlore.dev>
In-Reply-To: <377629@nixpkgs.nixlore.dev>
References: <377629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377629#issuecomment-2620999089
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.vllm
- python312Packages.vllm.dist
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip

  :x: 2 packages failed to build:

- rocmPackages.miopen
- zluda

  :white_check_mark: 10 packages built:

- discordo
- ollama-rocm
- rocmPackages.hipblas
- rocmPackages.hipsolver
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocsolver
- rocmPackages.tensile
- rocmPackages.tensile.dist
- terraform-providers.tfe
