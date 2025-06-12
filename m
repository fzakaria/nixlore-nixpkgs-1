From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] tp_smapi: 0.43 -> 0.44-unstable-2025-05-26; remove update script
Date: Thu, 12 Jun 2025 09:22:40 +0000
Message-ID: <416061.c2965820233@nixpkgs.nixlore.dev>
In-Reply-To: <416061@nixpkgs.nixlore.dev>
References: <416061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416061#issuecomment-2965820233
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416061`
Commit: `a21431a4960a7c377cbb71e11da9260d2beca061`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages-libre.tp_smapi (linuxKernel.packages.linux_libre.tp_smapi)

  :white_check_mark: 22 packages built:

- linuxKernel.packages.linux_5_10.tp_smapi
- linuxPackages_5_10_hardened.tp_smapi (linuxKernel.packages.linux_5_10_hardened.tp_smapi)
- linuxKernel.packages.linux_5_15.tp_smapi
- linuxPackages_5_15_hardened.tp_smapi (linuxKernel.packages.linux_5_15_hardened.tp_smapi)
- linuxKernel.packages.linux_5_4.tp_smapi
- linuxKernel.packages.linux_6_1.tp_smapi
- linuxPackages.tp_smapi (linuxKernel.packages.linux_6_12.tp_smapi)
- linuxPackages_hardened.tp_smapi (linuxPackages_6_12_hardened.tp_smapi)
- linuxKernel.packages.linux_6_13.tp_smapi
- linuxPackages_6_13_hardened.tp_smapi (linuxKernel.packages.linux_6_13_hardened.tp_smapi)
- linuxKernel.packages.linux_6_14.tp_smapi
- linuxPackages_6_14_hardened.tp_smapi (linuxKernel.packages.linux_6_14_hardened.tp_smapi)
- linuxPackages_latest.tp_smapi (linuxKernel.packages.linux_6_15.tp_smapi)
- linuxPackages_6_1_hardened.tp_smapi (linuxKernel.packages.linux_6_1_hardened.tp_smapi)
- linuxKernel.packages.linux_6_6.tp_smapi
- linuxPackages_6_6_hardened.tp_smapi (linuxKernel.packages.linux_6_6_hardened.tp_smapi)
- linuxPackages_ham.tp_smapi (linuxKernel.packages.linux_ham.tp_smapi)
- linuxPackages_latest-libre.tp_smapi (linuxKernel.packages.linux_latest_libre.tp_smapi)
- linuxPackages_lqx.tp_smapi (linuxKernel.packages.linux_lqx.tp_smapi)
- linuxPackages_xanmod.tp_smapi (linuxKernel.packages.linux_xanmod.tp_smapi)
- linuxPackages_xanmod_latest.tp_smapi (linuxKernel.packages.linux_xanmod_latest.tp_smapi, linuxPackages_xanmod_stable.tp_smapi)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)
