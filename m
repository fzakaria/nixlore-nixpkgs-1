From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.rocmlir: fix build failure
Date: Fri, 21 Feb 2025 18:48:29 +0000
Message-ID: <383994.r2633954781@nixpkgs.nixlore.dev>
In-Reply-To: <383994@nixpkgs.nixlore.dev>
References: <383994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383994#pullrequestreview-2633954781
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That change looks good. The output of `nixpkgs-review` does too.

Sidenote: Looks like `zluda` basically built successfully once after it was merged (https://github.com/NixOS/nixpkgs/pull/288644), and has been [broken ever since](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.zluda.x86_64-linux/all?page=2). I am guessing somebody should mark that as broken.
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383994`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip

  :x: 1 package failed to build:

- zluda

  :white_check_mark: 4 packages built:

- rocmPackages.miopen
- rocmPackages.rocmlir
- rocmPackages.rocmlir-rock
- rocmPackages.rocmlir.external

Reviewed-by: mschwaig <mschwaig@users.noreply.github.com>
