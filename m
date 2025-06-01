From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linuxPackages.nvidiaPackages.production: 570.144 -> 570.153.02
Date: Sun, 01 Jun 2025 13:13:25 +0000
Message-ID: <411926.c2927215639@nixpkgs.nixlore.dev>
In-Reply-To: <411926@nixpkgs.nixlore.dev>
References: <411926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411926#issuecomment-2927215639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411926`
Commit: `b80177afc9701b911356fe8b8934b020129f08b9`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_15.nvidia_x11, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_15.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_15.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_15.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_latest.lib32, linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11, linuxPackages_latest-libre.nvidia_x11_latest, linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin, linuxPackages_latest-libre.nvidia_x11_latest.bin, linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware, linuxPackages_latest-libre.nvidia_x11_latest.firmware, linuxPackages_latest-libre.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32, linuxPackages_latest-libre.nvidia_x11_latest.lib32, linuxPackages_latest-libre.nvidia_x11_production.lib32)
- monitor
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 123 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- gwe
- heroic
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open, linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11, linuxPackages_5_10_hardened.nvidia_x11_latest, linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin, linuxPackages_5_10_hardened.nvidia_x11_latest.bin, linuxPackages_5_10_hardened.nvidia_x11_production.bin)
- linuxPackages_5_10_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware, linuxPackages_5_10_hardened.nvidia_x11_latest.firmware, linuxPackages_5_10_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_10_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32, linuxPackages_5_10_hardened.nvidia_x11_latest.lib32, linuxPackages_5_10_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest_open, linuxPackages_5_10_hardened.nvidia_x11_production_open, linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_latest, linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open, linuxKernel.packages.linux_5_15.nvidia_x11_stable_open)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11, linuxPackages_5_15_hardened.nvidia_x11_latest, linuxPackages_5_15_hardened.nvidia_x11_production)
- linuxPackages_5_15_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin, linuxPackages_5_15_hardened.nvidia_x11_latest.bin, linuxPackages_5_15_hardened.nvidia_x11_production.bin)
- linuxPackages_5_15_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware, linuxPackages_5_15_hardened.nvidia_x11_latest.firmware, linuxPackages_5_15_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_15_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32, linuxPackages_5_15_hardened.nvidia_x11_latest.lib32, linuxPackages_5_15_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest_open, linuxPackages_5_15_hardened.nvidia_x11_production_open, linuxPackages_5_15_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_latest, linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32 (linuxKernel.packages.linux_5_4.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_4.nvidia_x11_latest_open (linuxKernel.packages.linux_5_4.nvidia_x11_production_open, linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_latest, linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open, linuxKernel.packages.linux_6_1.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxPackages.nvidia_x11_latest.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxPackages.nvidia_x11_latest.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11.lib32, linuxPackages.nvidia_x11_latest.lib32, linuxPackages.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12.nvidia_x11_latest_open, linuxPackages.nvidia_x11_production_open, linuxPackages.nvidia_x11_stable_open)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_6_12_hardened.nvidia_x11, linuxPackages_hardened.nvidia_x11_latest, linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11.bin (linuxPackages_6_12_hardened.nvidia_x11.bin, linuxPackages_hardened.nvidia_x11_latest.bin, linuxPackages_hardened.nvidia_x11_production.bin)
- linuxPackages_hardened.nvidia_x11.firmware (linuxPackages_6_12_hardened.nvidia_x11.firmware, linuxPackages_hardened.nvidia_x11_latest.firmware, linuxPackages_hardened.nvidia_x11_production.firmware)
- linuxPackages_hardened.nvidia_x11.lib32 (linuxPackages_6_12_hardened.nvidia_x11.lib32, linuxPackages_hardened.nvidia_x11_latest.lib32, linuxPackages_hardened.nvidia_x11_production.lib32)
- linuxPackages_hardened.nvidia_x11_latest_open (linuxPackages_6_12_hardened.nvidia_x11_latest_open, linuxPackages_hardened.nvidia_x11_production_open, linuxPackages_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_13.nvidia_x11 (linuxKernel.packages.linux_6_13.nvidia_x11_latest, linuxKernel.packages.linux_6_13.nvidia_x11_production)
- linuxKernel.packages.linux_6_13.nvidia_x11.bin (linuxKernel.packages.linux_6_13.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_13.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_13.nvidia_x11.firmware (linuxKernel.packages.linux_6_13.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_13.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_13.nvidia_x11.lib32 (linuxKernel.packages.linux_6_13.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_13.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_13.nvidia_x11_latest_open (linuxKernel.packages.linux_6_13.nvidia_x11_production_open, linuxKernel.packages.linux_6_13.nvidia_x11_stable_open)
- linuxPackages_6_13_hardened.nvidia_x11 (linuxKernel.packages.linux_6_13_hardened.nvidia_x11, linuxPackages_6_13_hardened.nvidia_x11_latest, linuxPackages_6_13_hardened.nvidia_x11_production)
- linuxPackages_6_13_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.bin, linuxPackages_6_13_hardened.nvidia_x11_latest.bin, linuxPackages_6_13_hardened.nvidia_x11_production.bin)
- linuxPackages_6_13_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.firmware, linuxPackages_6_13_hardened.nvidia_x11_latest.firmware, linuxPackages_6_13_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_13_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.lib32, linuxPackages_6_13_hardened.nvidia_x11_latest.lib32, linuxPackages_6_13_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_13_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_13_hardened.nvidia_x11_latest_open, linuxPackages_6_13_hardened.nvidia_x11_production_open, linuxPackages_6_13_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_14.nvidia_x11 (linuxKernel.packages.linux_6_14.nvidia_x11_latest, linuxKernel.packages.linux_6_14.nvidia_x11_production)
- linuxKernel.packages.linux_6_14.nvidia_x11.bin (linuxKernel.packages.linux_6_14.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_14.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_14.nvidia_x11.firmware (linuxKernel.packages.linux_6_14.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_14.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_14.nvidia_x11.lib32 (linuxKernel.packages.linux_6_14.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_14.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_14.nvidia_x11_latest_open (linuxKernel.packages.linux_6_14.nvidia_x11_production_open, linuxKernel.packages.linux_6_14.nvidia_x11_stable_open)
- linuxPackages_6_14_hardened.nvidia_x11 (linuxKernel.packages.linux_6_14_hardened.nvidia_x11, linuxPackages_6_14_hardened.nvidia_x11_latest, linuxPackages_6_14_hardened.nvidia_x11_production)
- linuxPackages_6_14_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.bin, linuxPackages_6_14_hardened.nvidia_x11_latest.bin, linuxPackages_6_14_hardened.nvidia_x11_production.bin)
- linuxPackages_6_14_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.firmware, linuxPackages_6_14_hardened.nvidia_x11_latest.firmware, linuxPackages_6_14_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_14_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.lib32, linuxPackages_6_14_hardened.nvidia_x11_latest.lib32, linuxPackages_6_14_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_14_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_14_hardened.nvidia_x11_latest_open, linuxPackages_6_14_hardened.nvidia_x11_production_open, linuxPackages_6_14_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_6_15.nvidia_x11_latest_open, linuxPackages_latest.nvidia_x11_production_open, linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_6_1_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11, linuxPackages_6_1_hardened.nvidia_x11_latest, linuxPackages_6_1_hardened.nvidia_x11_production)
- linuxPackages_6_1_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin, linuxPackages_6_1_hardened.nvidia_x11_latest.bin, linuxPackages_6_1_hardened.nvidia_x11_production.bin)
- linuxPackages_6_1_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware, linuxPackages_6_1_hardened.nvidia_x11_latest.firmware, linuxPackages_6_1_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_1_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32, linuxPackages_6_1_hardened.nvidia_x11_latest.lib32, linuxPackages_6_1_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_1_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest_open, linuxPackages_6_1_hardened.nvidia_x11_production_open, linuxPackages_6_1_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open, linuxKernel.packages.linux_6_6.nvidia_x11_stable_open)
- linuxPackages_6_6_hardened.nvidia_x11 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11, linuxPackages_6_6_hardened.nvidia_x11_latest, linuxPackages_6_6_hardened.nvidia_x11_production)
- linuxPackages_6_6_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin, linuxPackages_6_6_hardened.nvidia_x11_latest.bin, linuxPackages_6_6_hardened.nvidia_x11_production.bin)
- linuxPackages_6_6_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware, linuxPackages_6_6_hardened.nvidia_x11_latest.firmware, linuxPackages_6_6_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_6_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32, linuxPackages_6_6_hardened.nvidia_x11_latest.lib32, linuxPackages_6_6_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_6_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest_open, linuxPackages_6_6_hardened.nvidia_x11_production_open, linuxPackages_6_6_hardened.nvidia_x11_stable_open)
- linuxPackages_ham.nvidia_x11 (linuxKernel.packages.linux_ham.nvidia_x11, linuxPackages_ham.nvidia_x11_latest, linuxPackages_ham.nvidia_x11_production)
- linuxPackages_ham.nvidia_x11.bin (linuxKernel.packages.linux_ham.nvidia_x11.bin, linuxPackages_ham.nvidia_x11_latest.bin, linuxPackages_ham.nvidia_x11_production.bin)
- linuxPackages_ham.nvidia_x11.firmware (linuxKernel.packages.linux_ham.nvidia_x11.firmware, linuxPackages_ham.nvidia_x11_latest.firmware, linuxPackages_ham.nvidia_x11_production.firmware)
- linuxPackages_ham.nvidia_x11.lib32 (linuxKernel.packages.linux_ham.nvidia_x11.lib32, linuxPackages_ham.nvidia_x11_latest.lib32, linuxPackages_ham.nvidia_x11_production.lib32)
- linuxPackages_ham.nvidia_x11_latest_open (linuxKernel.packages.linux_ham.nvidia_x11_latest_open, linuxPackages_ham.nvidia_x11_production_open, linuxPackages_ham.nvidia_x11_stable_open)
- linuxPackages_latest-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest_open, linuxPackages_latest-libre.nvidia_x11_production_open, linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11, linuxPackages-libre.nvidia_x11_latest, linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin, linuxPackages-libre.nvidia_x11_latest.bin, linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware, linuxPackages-libre.nvidia_x11_latest.firmware, linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_libre.nvidia_x11.lib32, linuxPackages-libre.nvidia_x11_latest.lib32, linuxPackages-libre.nvidia_x11_production.lib32)
- linuxPackages-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_libre.nvidia_x11_latest_open, linuxPackages-libre.nvidia_x11_production_open, linuxPackages-libre.nvidia_x11_stable_open)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11, linuxPackages_lqx.nvidia_x11_latest, linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin, linuxPackages_lqx.nvidia_x11_latest.bin, linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware, linuxPackages_lqx.nvidia_x11_latest.firmware, linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32, linuxPackages_lqx.nvidia_x11_latest.lib32, linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_latest_open (linuxKernel.packages.linux_lqx.nvidia_x11_latest_open, linuxPackages_lqx.nvidia_x11_production_open, linuxPackages_lqx.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_latest, linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_latest.bin, linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_latest.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_latest.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open, linuxPackages_xanmod.nvidia_x11_production_open, linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_latest.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_latest.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_latest.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_latest.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_latest.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_latest.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_latest.nvidia_x11_stable_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_latest.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_latest.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_latest.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- nvfancontrol
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_latest, linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11_latest_open (linuxKernel.packages.linux_5_4.nvidia_x11_production_open, linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_15.nvidia_x11, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_15.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_15.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11, linuxPackages_latest-libre.nvidia_x11_latest, linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin, linuxPackages_latest-libre.nvidia_x11_latest.bin, linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware, linuxPackages_latest-libre.nvidia_x11_latest.firmware, linuxPackages_latest-libre.nvidia_x11_production.firmware)
- monitor
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 82 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- gwe
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open, linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11, linuxPackages_5_10_hardened.nvidia_x11_latest, linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin, linuxPackages_5_10_hardened.nvidia_x11_latest.bin, linuxPackages_5_10_hardened.nvidia_x11_production.bin)
- linuxPackages_5_10_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware, linuxPackages_5_10_hardened.nvidia_x11_latest.firmware, linuxPackages_5_10_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_10_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest_open, linuxPackages_5_10_hardened.nvidia_x11_production_open, linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_latest, linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open, linuxKernel.packages.linux_5_15.nvidia_x11_stable_open)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11, linuxPackages_5_15_hardened.nvidia_x11_latest, linuxPackages_5_15_hardened.nvidia_x11_production)
- linuxPackages_5_15_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin, linuxPackages_5_15_hardened.nvidia_x11_latest.bin, linuxPackages_5_15_hardened.nvidia_x11_production.bin)
- linuxPackages_5_15_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware, linuxPackages_5_15_hardened.nvidia_x11_latest.firmware, linuxPackages_5_15_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_15_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest_open, linuxPackages_5_15_hardened.nvidia_x11_production_open, linuxPackages_5_15_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_latest, linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open, linuxKernel.packages.linux_6_1.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxPackages.nvidia_x11_latest.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxPackages.nvidia_x11_latest.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12.nvidia_x11_latest_open, linuxPackages.nvidia_x11_production_open, linuxPackages.nvidia_x11_stable_open)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_6_12_hardened.nvidia_x11, linuxPackages_hardened.nvidia_x11_latest, linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11.bin (linuxPackages_6_12_hardened.nvidia_x11.bin, linuxPackages_hardened.nvidia_x11_latest.bin, linuxPackages_hardened.nvidia_x11_production.bin)
- linuxPackages_hardened.nvidia_x11.firmware (linuxPackages_6_12_hardened.nvidia_x11.firmware, linuxPackages_hardened.nvidia_x11_latest.firmware, linuxPackages_hardened.nvidia_x11_production.firmware)
- linuxPackages_hardened.nvidia_x11_latest_open (linuxPackages_6_12_hardened.nvidia_x11_latest_open, linuxPackages_hardened.nvidia_x11_production_open, linuxPackages_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_13.nvidia_x11 (linuxKernel.packages.linux_6_13.nvidia_x11_latest, linuxKernel.packages.linux_6_13.nvidia_x11_production)
- linuxKernel.packages.linux_6_13.nvidia_x11.bin (linuxKernel.packages.linux_6_13.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_13.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_13.nvidia_x11.firmware (linuxKernel.packages.linux_6_13.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_13.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_13.nvidia_x11_latest_open (linuxKernel.packages.linux_6_13.nvidia_x11_production_open, linuxKernel.packages.linux_6_13.nvidia_x11_stable_open)
- linuxPackages_6_13_hardened.nvidia_x11 (linuxKernel.packages.linux_6_13_hardened.nvidia_x11, linuxPackages_6_13_hardened.nvidia_x11_latest, linuxPackages_6_13_hardened.nvidia_x11_production)
- linuxPackages_6_13_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.bin, linuxPackages_6_13_hardened.nvidia_x11_latest.bin, linuxPackages_6_13_hardened.nvidia_x11_production.bin)
- linuxPackages_6_13_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.firmware, linuxPackages_6_13_hardened.nvidia_x11_latest.firmware, linuxPackages_6_13_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_13_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_13_hardened.nvidia_x11_latest_open, linuxPackages_6_13_hardened.nvidia_x11_production_open, linuxPackages_6_13_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_14.nvidia_x11 (linuxKernel.packages.linux_6_14.nvidia_x11_latest, linuxKernel.packages.linux_6_14.nvidia_x11_production)
- linuxKernel.packages.linux_6_14.nvidia_x11.bin (linuxKernel.packages.linux_6_14.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_14.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_14.nvidia_x11.firmware (linuxKernel.packages.linux_6_14.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_14.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_14.nvidia_x11_latest_open (linuxKernel.packages.linux_6_14.nvidia_x11_production_open, linuxKernel.packages.linux_6_14.nvidia_x11_stable_open)
- linuxPackages_6_14_hardened.nvidia_x11 (linuxKernel.packages.linux_6_14_hardened.nvidia_x11, linuxPackages_6_14_hardened.nvidia_x11_latest, linuxPackages_6_14_hardened.nvidia_x11_production)
- linuxPackages_6_14_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.bin, linuxPackages_6_14_hardened.nvidia_x11_latest.bin, linuxPackages_6_14_hardened.nvidia_x11_production.bin)
- linuxPackages_6_14_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.firmware, linuxPackages_6_14_hardened.nvidia_x11_latest.firmware, linuxPackages_6_14_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_14_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_14_hardened.nvidia_x11_latest_open, linuxPackages_6_14_hardened.nvidia_x11_production_open, linuxPackages_6_14_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_6_15.nvidia_x11_latest_open, linuxPackages_latest.nvidia_x11_production_open, linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_6_1_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11, linuxPackages_6_1_hardened.nvidia_x11_latest, linuxPackages_6_1_hardened.nvidia_x11_production)
- linuxPackages_6_1_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin, linuxPackages_6_1_hardened.nvidia_x11_latest.bin, linuxPackages_6_1_hardened.nvidia_x11_production.bin)
- linuxPackages_6_1_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware, linuxPackages_6_1_hardened.nvidia_x11_latest.firmware, linuxPackages_6_1_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_1_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest_open, linuxPackages_6_1_hardened.nvidia_x11_production_open, linuxPackages_6_1_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open, linuxKernel.packages.linux_6_6.nvidia_x11_stable_open)
- linuxPackages_6_6_hardened.nvidia_x11 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11, linuxPackages_6_6_hardened.nvidia_x11_latest, linuxPackages_6_6_hardened.nvidia_x11_production)
- linuxPackages_6_6_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin, linuxPackages_6_6_hardened.nvidia_x11_latest.bin, linuxPackages_6_6_hardened.nvidia_x11_production.bin)
- linuxPackages_6_6_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware, linuxPackages_6_6_hardened.nvidia_x11_latest.firmware, linuxPackages_6_6_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_6_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest_open, linuxPackages_6_6_hardened.nvidia_x11_production_open, linuxPackages_6_6_hardened.nvidia_x11_stable_open)
- linuxPackages_ham.nvidia_x11 (linuxKernel.packages.linux_ham.nvidia_x11, linuxPackages_ham.nvidia_x11_latest, linuxPackages_ham.nvidia_x11_production)
- linuxPackages_ham.nvidia_x11.bin (linuxKernel.packages.linux_ham.nvidia_x11.bin, linuxPackages_ham.nvidia_x11_latest.bin, linuxPackages_ham.nvidia_x11_production.bin)
- linuxPackages_ham.nvidia_x11.firmware (linuxKernel.packages.linux_ham.nvidia_x11.firmware, linuxPackages_ham.nvidia_x11_latest.firmware, linuxPackages_ham.nvidia_x11_production.firmware)
- linuxPackages_ham.nvidia_x11_latest_open (linuxKernel.packages.linux_ham.nvidia_x11_latest_open, linuxPackages_ham.nvidia_x11_production_open, linuxPackages_ham.nvidia_x11_stable_open)
- linuxPackages_latest-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest_open, linuxPackages_latest-libre.nvidia_x11_production_open, linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11, linuxPackages-libre.nvidia_x11_latest, linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin, linuxPackages-libre.nvidia_x11_latest.bin, linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware, linuxPackages-libre.nvidia_x11_latest.firmware, linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_libre.nvidia_x11_latest_open, linuxPackages-libre.nvidia_x11_production_open, linuxPackages-libre.nvidia_x11_stable_open)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- nvfancontrol
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

linuxPackages_latest.nvidia_x11
<pre>nvidia.o: warning: objtool: _nv035414rm+0x24: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv035413rm+0xca: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv035416rm+0x193: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv035418rm+0x17f: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv013509rm+0x5d: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv046215rm+0x12f: 'naked' return found in MITIGATION_RETHUNK build
  MODPOST Module.symvers
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-uvm.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-modeset.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-drm.o
ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__vma_start_write'
ERROR: modpost: GPL-incompatible module nvidia-drm.ko uses GPL-only symbol '__vma_start_write'
make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:1953: modpost] Error 2
make[2]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-570.153.02/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source'
make: *** [Makefile:115: modules] Error 2</pre>

linuxPackages_latest-libre.nvidia_x11
<pre>nvidia.o: warning: objtool: _nv035414rm+0x24: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv035413rm+0xca: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv035416rm+0x193: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv035418rm+0x17f: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv013509rm+0x5d: 'naked' return found in MITIGATION_RETHUNK build
nvidia.o: warning: objtool: _nv046215rm+0x12f: 'naked' return found in MITIGATION_RETHUNK build
  MODPOST Module.symvers
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-uvm.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-modeset.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-drm.o
ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__vma_start_write'
ERROR: modpost: GPL-incompatible module nvidia-drm.ko uses GPL-only symbol '__vma_start_write'
make[4]: *** [/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/Makefile:1953: modpost] Error 2
make[2]: *** [/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-570.153.02/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source'
make: *** [Makefile:115: modules] Error 2</pre>

monitor
<pre>  413 |                 gint _data_size_;
      |                      ^~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c: In function '__lambda53_':
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:915:46: warning: variable '_tmp106__length1' set but not used [-Wunused-but-set-variable]
  915 |                                         gint _tmp106__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:911:46: warning: variable '_tmp104__length1' set but not used [-Wunused-but-set-variable]
  911 |                                         gint _tmp104__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:907:46: warning: variable '_tmp102__length1' set but not used [-Wunused-but-set-variable]
  907 |                                         gint _tmp102__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:903:46: warning: variable '_tmp100__length1' set but not used [-Wunused-but-set-variable]
  903 |                                         gint _tmp100__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:881:22: warning: variable '_data_size_' set but not used [-Wunused-but-set-variable]
  881 |                 gint _data_size_;
      |                      ^~~~~~~~~~~
[138/230] Compiling C object src/libmonitor.so.p/meson-generated_Utils.c.o
ninja: build stopped: subcommand failed.</pre>

xpraWithNvenc
<pre>
/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous "fgets" (declared at line 654 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s, int __n,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous "fread" (declared at line 728 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __ptr,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous "fgets_unlocked" (declared at line 677 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous "fread_unlocked" (declared at line 756 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of "fs/share/xpra/cuda/XRGB_to_NV12.cu".

failed to rebuild the cuda kernels ['XRGB_to_NV12', 'XRGB_to_YUV444', 'BGRX_to_NV12', 'BGRX_to_YUV444', 'BGRX_to_RGB', 'RGBX_to_RGB', 'RGBA_to_RGBAP', 'BGRA_to_RGBAP']</pre>

---

Error logs: `aarch64-linux`

linuxPackages_latest.nvidia_x11
<pre>/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
ld -r -o nvidia-modeset/nv-modeset-interface.o nvidia-modeset/nvidia-modeset-linux.o nvidia-modeset/nv-kthread-q.o
  LD [M]  nvidia-modeset.o
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
  LD [M]  nvidia-uvm.o
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
  MODPOST Module.symvers
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-uvm.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-modeset.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-drm.o
ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__vma_start_write'
ERROR: modpost: GPL-incompatible module nvidia-drm.ko uses GPL-only symbol '__vma_start_write'
make[4]: *** [/nix/store/fm482kl2ygmz6v6h8rayvw4briyvm5vb-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/fm482kl2ygmz6v6h8rayvw4briyvm5vb-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:1953: modpost] Error 2
make[2]: *** [/nix/store/fm482kl2ygmz6v6h8rayvw4briyvm5vb-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-aarch64-570.153.02/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/fm482kl2ygmz6v6h8rayvw4briyvm5vb-linux-6.15-dev/lib/modules/6.15.0/source'
make: *** [Makefile:115: modules] Error 2</pre>

linuxPackages_latest-libre.nvidia_x11
<pre>ld -r -o nvidia-modeset/nv-modeset-interface.o nvidia-modeset/nvidia-modeset-linux.o nvidia-modeset/nv-kthread-q.o
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
  LD [M]  nvidia-drm.o
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
  LD [M]  nvidia-uvm.o
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: warning: -z relro ignored
  MODPOST Module.symvers
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-uvm.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-modeset.o
WARNING: modpost: missing MODULE_DESCRIPTION() in nvidia-drm.o
ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__vma_start_write'
ERROR: modpost: GPL-incompatible module nvidia-drm.ko uses GPL-only symbol '__vma_start_write'
make[4]: *** [/nix/store/r0b7dpcgrh217p33wafs21ifw65z1x2p-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/r0b7dpcgrh217p33wafs21ifw65z1x2p-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/Makefile:1953: modpost] Error 2
make[2]: *** [/nix/store/r0b7dpcgrh217p33wafs21ifw65z1x2p-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-aarch64-570.153.02/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/r0b7dpcgrh217p33wafs21ifw65z1x2p-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source'
make: *** [Makefile:115: modules] Error 2</pre>

monitor
<pre>subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:413:22: warning: variable '_data_size_' set but not used [-Wunused-but-set-variable]
  413 |                 gint _data_size_;
      |                      ^~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c: In function '__lambda53_':
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:915:46: warning: variable '_tmp106__length1' set but not used [-Wunused-but-set-variable]
  915 |                                         gint _tmp106__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:911:46: warning: variable '_tmp104__length1' set but not used [-Wunused-but-set-variable]
  911 |                                         gint _tmp104__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:907:46: warning: variable '_tmp102__length1' set but not used [-Wunused-but-set-variable]
  907 |                                         gint _tmp102__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:903:46: warning: variable '_tmp100__length1' set but not used [-Wunused-but-set-variable]
  903 |                                         gint _tmp100__length1;
      |                                              ^~~~~~~~~~~~~~~~
subprojects/live-chart/tests/livechart-test.p/min_bound_line.c:881:22: warning: variable '_data_size_' set but not used [-Wunused-but-set-variable]
  881 |                 gint _data_size_;
      |                      ^~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

xpraWithNvenc
<pre>
/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous "fgets" (declared at line 654 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s, int __n,
  ^

/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous "fread" (declared at line 728 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __ptr,
  ^

/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous "fgets_unlocked" (declared at line 677 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s,
  ^

/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous "fread_unlocked" (declared at line 756 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of "fs/share/xpra/cuda/XRGB_to_YUV444.cu".

failed to rebuild the cuda kernels ['XRGB_to_NV12', 'XRGB_to_YUV444', 'BGRX_to_NV12', 'BGRX_to_YUV444', 'BGRX_to_RGB', 'RGBX_to_RGB', 'RGBA_to_RGBAP', 'BGRA_to_RGBAP']</pre>
