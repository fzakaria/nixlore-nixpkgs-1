From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: Fix kernel compilation for gfx1010
Date: Thu, 15 May 2025 02:01:00 +0000
Message-ID: <406991.c2881998997@nixpkgs.nixlore.dev>
In-Reply-To: <406991@nixpkgs.nixlore.dev>
References: <406991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406991#issuecomment-2881998997
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406991 --checkout commit --skip-package-regex python313Packages.* --skip-package-regex rocmPackages_5.* --skip-package-regex .*mivisionx.*`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- rocmPackages.composable_kernel_base
- rocmPackages_6.composable_kernel_base

  :x: 9 packages failed to build:

- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_6.miopen, rocmPackages_6.miopen-hip)
- zluda
