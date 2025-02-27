From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.142 -> 570.124.04
Date: Thu, 27 Feb 2025 18:54:15 +0000
Message-ID: <385604.c2688831808@nixpkgs.nixlore.dev>
In-Reply-To: <385604@nixpkgs.nixlore.dev>
References: <385604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385604#issuecomment-2688831808
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385604 --checkout commit`

---
### `x86_64-linux`

  :fast_forward: 40 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_stable_open
- linuxPackages_5_4_hardened.nvidia_x11
- linuxPackages_5_4_hardened.nvidia_x11.bin
- linuxPackages_5_4_hardened.nvidia_x11.firmware
- linuxPackages_5_4_hardened.nvidia_x11.lib32
- linuxPackages_5_4_hardened.nvidia_x11_beta
- linuxPackages_5_4_hardened.nvidia_x11_beta.bin
- linuxPackages_5_4_hardened.nvidia_x11_beta.firmware
- linuxPackages_5_4_hardened.nvidia_x11_beta.lib32
- linuxPackages_5_4_hardened.nvidia_x11_beta_open
- linuxPackages_5_4_hardened.nvidia_x11_latest
- linuxPackages_5_4_hardened.nvidia_x11_latest.bin
- linuxPackages_5_4_hardened.nvidia_x11_latest.firmware
- linuxPackages_5_4_hardened.nvidia_x11_latest.lib32
- linuxPackages_5_4_hardened.nvidia_x11_latest_open
- linuxPackages_5_4_hardened.nvidia_x11_production
- linuxPackages_5_4_hardened.nvidia_x11_production.bin
- linuxPackages_5_4_hardened.nvidia_x11_production.firmware
- linuxPackages_5_4_hardened.nvidia_x11_production.lib32
- linuxPackages_5_4_hardened.nvidia_x11_production_open
- linuxPackages_5_4_hardened.nvidia_x11_stable_open

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_beta ,linuxKernel.packages.linux_5_4.nvidia_x11_latest ,linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin ,linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin ,linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware ,linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware ,linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32 (linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32 ,linuxKernel.packages.linux_5_4.nvidia_x11_latest.lib32 ,linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4.nvidia_x11_latest_open ,linuxKernel.packages.linux_5_4.nvidia_x11_production_open ,linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)

  :white_check_mark: 109 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- gwe
- heroic
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_beta ,linuxKernel.packages.linux_5_10.nvidia_x11_latest ,linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin ,linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin ,linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware ,linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware ,linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32 ,linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32 ,linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_latest_open ,linuxKernel.packages.linux_5_10.nvidia_x11_production_open ,linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11 ,linuxPackages_5_10_hardened.nvidia_x11_beta ,linuxPackages_5_10_hardened.nvidia_x11_latest ,linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin ,linuxPackages_5_10_hardened.nvidia_x11_beta.bin ,linuxPackages_5_10_hardened.nvidia_x11_latest.bin ,linuxPackages_5_10_hardened.nvidia_x11_production.bin)
- linuxPackages_5_10_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware ,linuxPackages_5_10_hardened.nvidia_x11_beta.firmware ,linuxPackages_5_10_hardened.nvidia_x11_latest.firmware ,linuxPackages_5_10_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_10_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32 ,linuxPackages_5_10_hardened.nvidia_x11_beta.lib32 ,linuxPackages_5_10_hardened.nvidia_x11_latest.lib32 ,linuxPackages_5_10_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open ,linuxPackages_5_10_hardened.nvidia_x11_latest_open ,linuxPackages_5_10_hardened.nvidia_x11_production_open ,linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_beta ,linuxKernel.packages.linux_5_15.nvidia_x11_latest ,linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin ,linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin ,linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware ,linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware ,linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32 ,linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32 ,linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_latest_open ,linuxKernel.packages.linux_5_15.nvidia_x11_production_open ,linuxKernel.packages.linux_5_15.nvidia_x11_stable_open)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11 ,linuxPackages_5_15_hardened.nvidia_x11_beta ,linuxPackages_5_15_hardened.nvidia_x11_latest ,linuxPackages_5_15_hardened.nvidia_x11_production)
- linuxPackages_5_15_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin ,linuxPackages_5_15_hardened.nvidia_x11_beta.bin ,linuxPackages_5_15_hardened.nvidia_x11_latest.bin ,linuxPackages_5_15_hardened.nvidia_x11_production.bin)
- linuxPackages_5_15_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware ,linuxPackages_5_15_hardened.nvidia_x11_beta.firmware ,linuxPackages_5_15_hardened.nvidia_x11_latest.firmware ,linuxPackages_5_15_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_15_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32 ,linuxPackages_5_15_hardened.nvidia_x11_beta.lib32 ,linuxPackages_5_15_hardened.nvidia_x11_latest.lib32 ,linuxPackages_5_15_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open ,linuxPackages_5_15_hardened.nvidia_x11_latest_open ,linuxPackages_5_15_hardened.nvidia_x11_production_open ,linuxPackages_5_15_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_beta ,linuxKernel.packages.linux_6_1.nvidia_x11_latest ,linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin ,linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin ,linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware ,linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware ,linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32 ,linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32 ,linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_latest_open ,linuxKernel.packages.linux_6_1.nvidia_x11_production_open ,linuxKernel.packages.linux_6_1.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_11.nvidia_x11 (linuxKernel.packages.linux_6_11.nvidia_x11_beta ,linuxKernel.packages.linux_6_11.nvidia_x11_latest ,linuxKernel.packages.linux_6_11.nvidia_x11_production)
- linuxKernel.packages.linux_6_11.nvidia_x11.bin (linuxKernel.packages.linux_6_11.nvidia_x11_beta.bin ,linuxKernel.packages.linux_6_11.nvidia_x11_latest.bin ,linuxKernel.packages.linux_6_11.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_11.nvidia_x11.firmware (linuxKernel.packages.linux_6_11.nvidia_x11_beta.firmware ,linuxKernel.packages.linux_6_11.nvidia_x11_latest.firmware ,linuxKernel.packages.linux_6_11.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_11.nvidia_x11.lib32 (linuxKernel.packages.linux_6_11.nvidia_x11_beta.lib32 ,linuxKernel.packages.linux_6_11.nvidia_x11_latest.lib32 ,linuxKernel.packages.linux_6_11.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_11.nvidia_x11_beta_open (linuxKernel.packages.linux_6_11.nvidia_x11_latest_open ,linuxKernel.packages.linux_6_11.nvidia_x11_production_open ,linuxKernel.packages.linux_6_11.nvidia_x11_stable_open)
- linuxPackages_6_11_hardened.nvidia_x11 (linuxKernel.packages.linux_6_11_hardened.nvidia_x11 ,linuxPackages_6_11_hardened.nvidia_x11_beta ,linuxPackages_6_11_hardened.nvidia_x11_latest ,linuxPackages_6_11_hardened.nvidia_x11_production)
- linuxPackages_6_11_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_11_hardened.nvidia_x11.bin ,linuxPackages_6_11_hardened.nvidia_x11_beta.bin ,linuxPackages_6_11_hardened.nvidia_x11_latest.bin ,linuxPackages_6_11_hardened.nvidia_x11_production.bin)
- linuxPackages_6_11_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_11_hardened.nvidia_x11.firmware ,linuxPackages_6_11_hardened.nvidia_x11_beta.firmware ,linuxPackages_6_11_hardened.nvidia_x11_latest.firmware ,linuxPackages_6_11_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_11_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_11_hardened.nvidia_x11.lib32 ,linuxPackages_6_11_hardened.nvidia_x11_beta.lib32 ,linuxPackages_6_11_hardened.nvidia_x11_latest.lib32 ,linuxPackages_6_11_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_11_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_11_hardened.nvidia_x11_beta_open ,linuxPackages_6_11_hardened.nvidia_x11_latest_open ,linuxPackages_6_11_hardened.nvidia_x11_production_open ,linuxPackages_6_11_hardened.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11 ,linuxPackages.nvidia_x11_beta ,linuxPackages.nvidia_x11_latest ,linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin ,linuxPackages.nvidia_x11_beta.bin ,linuxPackages.nvidia_x11_latest.bin ,linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware ,linuxPackages.nvidia_x11_beta.firmware ,linuxPackages.nvidia_x11_latest.firmware ,linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11.lib32 ,linuxPackages.nvidia_x11_beta.lib32 ,linuxPackages.nvidia_x11_latest.lib32 ,linuxPackages.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_beta_open ,linuxPackages.nvidia_x11_latest_open ,linuxPackages.nvidia_x11_production_open ,linuxPackages.nvidia_x11_stable_open)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_6_12_hardened.nvidia_x11 ,linuxPackages_hardened.nvidia_x11_beta ,linuxPackages_hardened.nvidia_x11_latest ,linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11.bin (linuxPackages_6_12_hardened.nvidia_x11.bin ,linuxPackages_hardened.nvidia_x11_beta.bin ,linuxPackages_hardened.nvidia_x11_latest.bin ,linuxPackages_hardened.nvidia_x11_production.bin)
- linuxPackages_hardened.nvidia_x11.firmware (linuxPackages_6_12_hardened.nvidia_x11.firmware ,linuxPackages_hardened.nvidia_x11_beta.firmware ,linuxPackages_hardened.nvidia_x11_latest.firmware ,linuxPackages_hardened.nvidia_x11_production.firmware)
- linuxPackages_hardened.nvidia_x11.lib32 (linuxPackages_6_12_hardened.nvidia_x11.lib32 ,linuxPackages_hardened.nvidia_x11_beta.lib32 ,linuxPackages_hardened.nvidia_x11_latest.lib32 ,linuxPackages_hardened.nvidia_x11_production.lib32)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_6_12_hardened.nvidia_x11_beta_open ,linuxPackages_hardened.nvidia_x11_latest_open ,linuxPackages_hardened.nvidia_x11_production_open ,linuxPackages_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_13.nvidia_x11 ,linuxPackages_latest.nvidia_x11_beta ,linuxPackages_latest.nvidia_x11_latest ,linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_13.nvidia_x11.bin ,linuxPackages_latest.nvidia_x11_beta.bin ,linuxPackages_latest.nvidia_x11_latest.bin ,linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_13.nvidia_x11.firmware ,linuxPackages_latest.nvidia_x11_beta.firmware ,linuxPackages_latest.nvidia_x11_latest.firmware ,linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_13.nvidia_x11.lib32 ,linuxPackages_latest.nvidia_x11_beta.lib32 ,linuxPackages_latest.nvidia_x11_latest.lib32 ,linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_13.nvidia_x11_beta_open ,linuxPackages_latest.nvidia_x11_latest_open ,linuxPackages_latest.nvidia_x11_production_open ,linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_6_1_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11 ,linuxPackages_6_1_hardened.nvidia_x11_beta ,linuxPackages_6_1_hardened.nvidia_x11_latest ,linuxPackages_6_1_hardened.nvidia_x11_production)
- linuxPackages_6_1_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin ,linuxPackages_6_1_hardened.nvidia_x11_beta.bin ,linuxPackages_6_1_hardened.nvidia_x11_latest.bin ,linuxPackages_6_1_hardened.nvidia_x11_production.bin)
- linuxPackages_6_1_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware ,linuxPackages_6_1_hardened.nvidia_x11_beta.firmware ,linuxPackages_6_1_hardened.nvidia_x11_latest.firmware ,linuxPackages_6_1_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_1_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32 ,linuxPackages_6_1_hardened.nvidia_x11_beta.lib32 ,linuxPackages_6_1_hardened.nvidia_x11_latest.lib32 ,linuxPackages_6_1_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_1_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open ,linuxPackages_6_1_hardened.nvidia_x11_latest_open ,linuxPackages_6_1_hardened.nvidia_x11_production_open ,linuxPackages_6_1_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_beta ,linuxKernel.packages.linux_6_6.nvidia_x11_latest ,linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin ,linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin ,linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware ,linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware ,linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32 ,linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32 ,linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_latest_open ,linuxKernel.packages.linux_6_6.nvidia_x11_production_open ,linuxKernel.packages.linux_6_6.nvidia_x11_stable_open)
- linuxPackages_6_6_hardened.nvidia_x11 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11 ,linuxPackages_6_6_hardened.nvidia_x11_beta ,linuxPackages_6_6_hardened.nvidia_x11_latest ,linuxPackages_6_6_hardened.nvidia_x11_production)
- linuxPackages_6_6_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin ,linuxPackages_6_6_hardened.nvidia_x11_beta.bin ,linuxPackages_6_6_hardened.nvidia_x11_latest.bin ,linuxPackages_6_6_hardened.nvidia_x11_production.bin)
- linuxPackages_6_6_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware ,linuxPackages_6_6_hardened.nvidia_x11_beta.firmware ,linuxPackages_6_6_hardened.nvidia_x11_latest.firmware ,linuxPackages_6_6_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_6_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32 ,linuxPackages_6_6_hardened.nvidia_x11_beta.lib32 ,linuxPackages_6_6_hardened.nvidia_x11_latest.lib32 ,linuxPackages_6_6_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_6_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open ,linuxPackages_6_6_hardened.nvidia_x11_latest_open ,linuxPackages_6_6_hardened.nvidia_x11_production_open ,linuxPackages_6_6_hardened.nvidia_x11_stable_open)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11 ,linuxPackages_latest-libre.nvidia_x11_beta ,linuxPackages_latest-libre.nvidia_x11_latest ,linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin ,linuxPackages_latest-libre.nvidia_x11_beta.bin ,linuxPackages_latest-libre.nvidia_x11_latest.bin ,linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware ,linuxPackages_latest-libre.nvidia_x11_beta.firmware ,linuxPackages_latest-libre.nvidia_x11_latest.firmware ,linuxPackages_latest-libre.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32 ,linuxPackages_latest-libre.nvidia_x11_beta.lib32 ,linuxPackages_latest-libre.nvidia_x11_latest.lib32 ,linuxPackages_latest-libre.nvidia_x11_production.lib32)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open ,linuxPackages_latest-libre.nvidia_x11_latest_open ,linuxPackages_latest-libre.nvidia_x11_production_open ,linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11 ,linuxPackages-libre.nvidia_x11_beta ,linuxPackages-libre.nvidia_x11_latest ,linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin ,linuxPackages-libre.nvidia_x11_beta.bin ,linuxPackages-libre.nvidia_x11_latest.bin ,linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware ,linuxPackages-libre.nvidia_x11_beta.firmware ,linuxPackages-libre.nvidia_x11_latest.firmware ,linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_libre.nvidia_x11.lib32 ,linuxPackages-libre.nvidia_x11_beta.lib32 ,linuxPackages-libre.nvidia_x11_latest.lib32 ,linuxPackages-libre.nvidia_x11_production.lib32)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open ,linuxPackages-libre.nvidia_x11_latest_open ,linuxPackages-libre.nvidia_x11_production_open ,linuxPackages-libre.nvidia_x11_stable_open)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11 ,linuxPackages_lqx.nvidia_x11_beta ,linuxPackages_lqx.nvidia_x11_latest ,linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin ,linuxPackages_lqx.nvidia_x11_beta.bin ,linuxPackages_lqx.nvidia_x11_latest.bin ,linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware ,linuxPackages_lqx.nvidia_x11_beta.firmware ,linuxPackages_lqx.nvidia_x11_latest.firmware ,linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32 ,linuxPackages_lqx.nvidia_x11_beta.lib32 ,linuxPackages_lqx.nvidia_x11_latest.lib32 ,linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open ,linuxPackages_lqx.nvidia_x11_latest_open ,linuxPackages_lqx.nvidia_x11_production_open ,linuxPackages_lqx.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11 ,linuxPackages_xanmod.nvidia_x11_beta ,linuxPackages_xanmod.nvidia_x11_latest ,linuxPackages_xanmod.nvidia_x11_production ,linuxPackages_xanmod_latest.nvidia_x11 ,linuxPackages_xanmod_latest.nvidia_x11_beta ,linuxPackages_xanmod_latest.nvidia_x11_latest ,linuxPackages_xanmod_latest.nvidia_x11_production ,linuxPackages_xanmod_stable.nvidia_x11 ,linuxPackages_xanmod_stable.nvidia_x11_beta ,linuxPackages_xanmod_stable.nvidia_x11_latest ,linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin ,linuxPackages_xanmod.nvidia_x11_beta.bin ,linuxPackages_xanmod.nvidia_x11_latest.bin ,linuxPackages_xanmod.nvidia_x11_production.bin ,linuxPackages_xanmod_latest.nvidia_x11.bin ,linuxPackages_xanmod_latest.nvidia_x11_beta.bin ,linuxPackages_xanmod_latest.nvidia_x11_latest.bin ,linuxPackages_xanmod_latest.nvidia_x11_production.bin ,linuxPackages_xanmod_stable.nvidia_x11.bin ,linuxPackages_xanmod_stable.nvidia_x11_beta.bin ,linuxPackages_xanmod_stable.nvidia_x11_latest.bin ,linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware ,linuxPackages_xanmod.nvidia_x11_beta.firmware ,linuxPackages_xanmod.nvidia_x11_latest.firmware ,linuxPackages_xanmod.nvidia_x11_production.firmware ,linuxPackages_xanmod_latest.nvidia_x11.firmware ,linuxPackages_xanmod_latest.nvidia_x11_beta.firmware ,linuxPackages_xanmod_latest.nvidia_x11_latest.firmware ,linuxPackages_xanmod_latest.nvidia_x11_production.firmware ,linuxPackages_xanmod_stable.nvidia_x11.firmware ,linuxPackages_xanmod_stable.nvidia_x11_beta.firmware ,linuxPackages_xanmod_stable.nvidia_x11_latest.firmware ,linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32 ,linuxPackages_xanmod.nvidia_x11_beta.lib32 ,linuxPackages_xanmod.nvidia_x11_latest.lib32 ,linuxPackages_xanmod.nvidia_x11_production.lib32 ,linuxPackages_xanmod_latest.nvidia_x11.lib32 ,linuxPackages_xanmod_latest.nvidia_x11_beta.lib32 ,linuxPackages_xanmod_latest.nvidia_x11_latest.lib32 ,linuxPackages_xanmod_latest.nvidia_x11_production.lib32 ,linuxPackages_xanmod_stable.nvidia_x11.lib32 ,linuxPackages_xanmod_stable.nvidia_x11_beta.lib32 ,linuxPackages_xanmod_stable.nvidia_x11_latest.lib32 ,linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open ,linuxPackages_xanmod.nvidia_x11_latest_open ,linuxPackages_xanmod.nvidia_x11_production_open ,linuxPackages_xanmod.nvidia_x11_stable_open ,linuxPackages_xanmod_latest.nvidia_x11_beta_open ,linuxPackages_xanmod_latest.nvidia_x11_latest_open ,linuxPackages_xanmod_latest.nvidia_x11_production_open ,linuxPackages_xanmod_latest.nvidia_x11_stable_open ,linuxPackages_xanmod_stable.nvidia_x11_beta_open ,linuxPackages_xanmod_stable.nvidia_x11_latest_open ,linuxPackages_xanmod_stable.nvidia_x11_production_open ,linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11 ,linuxPackages_zen.nvidia_x11_beta ,linuxPackages_zen.nvidia_x11_latest ,linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin ,linuxPackages_zen.nvidia_x11_beta.bin ,linuxPackages_zen.nvidia_x11_latest.bin ,linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware ,linuxPackages_zen.nvidia_x11_beta.firmware ,linuxPackages_zen.nvidia_x11_latest.firmware ,linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32 ,linuxPackages_zen.nvidia_x11_beta.lib32 ,linuxPackages_zen.nvidia_x11_latest.lib32 ,linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open ,linuxPackages_zen.nvidia_x11_latest_open ,linuxPackages_zen.nvidia_x11_production_open ,linuxPackages_zen.nvidia_x11_stable_open)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- monitor
- nvfancontrol
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin
- xpraWithNvenc
- xpraWithNvenc.dist
