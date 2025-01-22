From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.nvidiaPackages.{stable,latest,beta}: fix build
Date: Wed, 22 Jan 2025 17:27:17 +0000
Message-ID: <375838.c2607842379@nixpkgs.nixlore.dev>
In-Reply-To: <375838@nixpkgs.nixlore.dev>
References: <375838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375838#issuecomment-2607842379
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [nixpkgs-reviewd](https://github.com/Bot-wxt1221/nixpkgs-reviewd) workflow finished

**Status and logs**: https://github.com/Bot-wxt1221/nixpkgs-reviewd/actions/runs/12911194299

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375838`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production_open

  :x: 115 packages failed to build:

- gwe
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11.bin
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1.nvidia_x11
- linuxKernel.packages.linux_6_1.nvidia_x11.bin
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_6_11.nvidia_x11
- linuxKernel.packages.linux_6_11.nvidia_x11.bin
- linuxKernel.packages.linux_6_11.nvidia_x11.firmware
- linuxKernel.packages.linux_6_11.nvidia_x11.lib32
- linuxKernel.packages.linux_6_11.nvidia_x11_production_open
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_6_12.nvidia_x11
- linuxKernel.packages.linux_6_12.nvidia_x11.bin
- linuxKernel.packages.linux_6_12.nvidia_x11.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_production_open
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_production_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_13.nvidia_x11
- linuxKernel.packages.linux_6_13.nvidia_x11.bin
- linuxKernel.packages.linux_6_13.nvidia_x11.firmware
- linuxKernel.packages.linux_6_13.nvidia_x11.lib32
- linuxKernel.packages.linux_6_13.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_13.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11.bin
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11
- linuxKernel.packages.linux_latest_libre.nvidia_x11.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11.bin
- linuxKernel.packages.linux_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11.bin
- linuxKernel.packages.linux_zen.nvidia_x11.firmware
- linuxKernel.packages.linux_zen.nvidia_x11.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree

  :white_check_mark: 89 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_11.nvidia_x11_beta
- linuxKernel.packages.linux_6_11.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_11.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_11.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_11.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_6_13.nvidia_x11_beta
- linuxKernel.packages.linux_6_13.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_13.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_13.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11_beta
- linuxKernel.packages.linux_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11_beta
- linuxKernel.packages.linux_zen.nvidia_x11_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
