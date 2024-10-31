From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: added fix for kernel version 6.12
Date: Thu, 31 Oct 2024 21:51:47 +0000
Message-ID: <347471.c2450872334@nixpkgs.nixlore.dev>
In-Reply-To: <347471@nixpkgs.nixlore.dev>
References: <347471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347471#issuecomment-2450872334
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347471`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.xone
- linuxKernel.packages.linux_6_10.xone
- linuxPackages_5_4_hardened.xone

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.xone
- linuxPackages_5_10_hardened.xone (linuxKernel.packages.linux_5_10_hardened.xone)
- linuxKernel.packages.linux_5_4.xone

  :white_check_mark: 13 packages built:

- linuxKernel.packages.linux_5_15.xone
- linuxPackages_5_15_hardened.xone (linuxKernel.packages.linux_5_15_hardened.xone)
- linuxKernel.packages.linux_6_1.xone
- linuxPackages_latest.xone (linuxKernel.packages.linux_6_11.xone)
- linuxPackages_6_1_hardened.xone (linuxKernel.packages.linux_6_1_hardened.xone)
- linuxPackages.xone (linuxKernel.packages.linux_6_6.xone)
- linuxPackages_hardened.xone (linuxPackages_6_6_hardened.xone)
- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone ,linuxPackages_xanmod_stable.xone)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
