From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] looking-glass-client: B7-rc1 -> B7
Date: Thu, 20 Mar 2025 22:56:15 +0000
Message-ID: <391417.c2741841296@nixpkgs.nixlore.dev>
In-Reply-To: <391417@nixpkgs.nixlore.dev>
References: <391417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391417#issuecomment-2741841296
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391417`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.kvmfr
- linuxPackages_5_4_hardened.kvmfr

  :x: 1 package failed to build:

- linuxPackages-libre.kvmfr (linuxKernel.packages.linux_libre.kvmfr)

  :white_check_mark: 21 packages built:

- linuxKernel.packages.linux_5_10.kvmfr
- linuxPackages_5_10_hardened.kvmfr (linuxKernel.packages.linux_5_10_hardened.kvmfr)
- linuxKernel.packages.linux_5_15.kvmfr
- linuxPackages_5_15_hardened.kvmfr (linuxKernel.packages.linux_5_15_hardened.kvmfr)
- linuxKernel.packages.linux_5_4.kvmfr
- linuxKernel.packages.linux_6_1.kvmfr
- linuxKernel.packages.linux_6_11.kvmfr
- linuxPackages_6_11_hardened.kvmfr (linuxKernel.packages.linux_6_11_hardened.kvmfr)
- linuxKernel.packages.linux_6_12.kvmfr
- linuxPackages_6_12_hardened.kvmfr (linuxKernel.packages.linux_6_12_hardened.kvmfr)
- linuxPackages_latest.kvmfr (linuxKernel.packages.linux_6_13.kvmfr)
- linuxPackages_6_1_hardened.kvmfr (linuxKernel.packages.linux_6_1_hardened.kvmfr)
- linuxPackages.kvmfr (linuxKernel.packages.linux_6_6.kvmfr)
- linuxPackages_hardened.kvmfr (linuxPackages_6_6_hardened.kvmfr)
- linuxPackages_latest-libre.kvmfr (linuxKernel.packages.linux_latest_libre.kvmfr)
- linuxPackages_lqx.kvmfr (linuxKernel.packages.linux_lqx.kvmfr)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod_latest.kvmfr (linuxKernel.packages.linux_xanmod_latest.kvmfr, linuxPackages_xanmod_stable.kvmfr)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)
- looking-glass-client
- obs-studio-plugins.looking-glass-obs
