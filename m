From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.100 -> 550.107.02
Date: Mon, 29 Jul 2024 17:36:47 +0000
Message-ID: <330894.c2256534032@nixpkgs.nixlore.dev>
In-Reply-To: <330894@nixpkgs.nixlore.dev>
References: <330894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330894#issuecomment-2256534032
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330894` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  115 packages built:

- linuxKernel.packages.linux_4_19.nvidia_x11_production
- linuxKernel.packages.linux_4_19.nvidia_x11_production.bin
- linuxKernel.packages.linux_4_19.nvidia_x11_production.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11_production.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_production_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production_open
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
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1.nvidia_x11_production
- linuxKernel.packages.linux_6_1.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_6_10.nvidia_x11_production
- linuxKernel.packages.linux_6_10.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_10.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_10.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_10.nvidia_x11_production_open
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
- linuxKernel.packages.linux_6_8.nvidia_x11_production
- linuxKernel.packages.linux_6_8.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_8.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_8.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_8.nvidia_x11_production_open
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_production
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_6_9.nvidia_x11_production
- linuxKernel.packages.linux_6_9.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_9.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_9.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_9.nvidia_x11_production_open
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_production
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production_open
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
