From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linuxPackages.nvidiaPackages.production: fix for linux 6.15
Date: Sun, 15 Jun 2025 14:00:22 +0000
Message-ID: <416770.r2929585774@nixpkgs.nixlore.dev>
In-Reply-To: <416770@nixpkgs.nixlore.dev>
References: <416770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416770#pullrequestreview-2929585774
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 416770`

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/15655580018

---
### `x86_64-linux` (sandbox = true)

  :x: 5 packages failed to build:

- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11, linuxPackages-libre.nvidia_x11_latest, linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin, linuxPackages-libre.nvidia_x11_latest.bin, linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware, linuxPackages-libre.nvidia_x11_latest.firmware, linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_libre.nvidia_x11.lib32, linuxPackages-libre.nvidia_x11_latest.lib32, linuxPackages-libre.nvidia_x11_production.lib32)
- linuxPackages-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_libre.nvidia_x11_latest_open, linuxPackages-libre.nvidia_x11_production_open, linuxPackages-libre.nvidia_x11_stable_open)

  :white_check_mark: 114 packages built:

- gwe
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
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_15.nvidia_x11, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_15.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_15.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_15.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_latest.lib32, linuxPackages_latest.nvidia_x11_production.lib32)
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
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11, linuxPackages_latest-libre.nvidia_x11_latest, linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin, linuxPackages_latest-libre.nvidia_x11_latest.bin, linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware, linuxPackages_latest-libre.nvidia_x11_latest.firmware, linuxPackages_latest-libre.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32, linuxPackages_latest-libre.nvidia_x11_latest.lib32, linuxPackages_latest-libre.nvidia_x11_production.lib32)
- linuxPackages_latest-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest_open, linuxPackages_latest-libre.nvidia_x11_production_open, linuxPackages_latest-libre.nvidia_x11_stable_open)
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
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
