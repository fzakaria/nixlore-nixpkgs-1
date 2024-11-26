From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] linuxPackages.nvidiaPackages.production: 550.127.05 -> 550.135
Date: Tue, 26 Nov 2024 18:59:51 +0000
Message-ID: <359290.c2501708256@nixpkgs.nixlore.dev>
In-Reply-To: <359290@nixpkgs.nixlore.dev>
References: <359290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359290#issuecomment-2501708256
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 359290`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production_open

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_latest_libre.nvidia_x11_production
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production_open

  :white_check_mark: 85 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_production
- linuxKernel.packages.linux_5_10.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_production
- linuxKernel.packages.linux_5_15.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_4.nvidia_x11_production
- linuxKernel.packages.linux_5_4.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1.nvidia_x11_production
- linuxKernel.packages.linux_6_1.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_6_11.nvidia_x11_production
- linuxKernel.packages.linux_6_11.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_11.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_11.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_11.nvidia_x11_production_open
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_production
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_6_12.nvidia_x11_production
- linuxKernel.packages.linux_6_12.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6.nvidia_x11_production
- linuxKernel.packages.linux_6_6.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_production_open
- linuxKernel.packages.linux_hardened.nvidia_x11_production (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11_production.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_production.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_production_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_libre.nvidia_x11_production
- linuxKernel.packages.linux_libre.nvidia_x11_production.bin
- linuxKernel.packages.linux_libre.nvidia_x11_production.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_production.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_lqx.nvidia_x11_production
- linuxKernel.packages.linux_lqx.nvidia_x11_production.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_production.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_production.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_production
- linuxKernel.packages.linux_xanmod.nvidia_x11_production.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_production.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_production.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11_production
- linuxKernel.packages.linux_zen.nvidia_x11_production.bin
- linuxKernel.packages.linux_zen.nvidia_x11_production.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_production.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
