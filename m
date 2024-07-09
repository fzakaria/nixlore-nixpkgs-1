From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.90.07 -> 550.100
Date: Tue, 09 Jul 2024 15:58:25 +0000
Message-ID: <325881.c2218081986@nixpkgs.nixlore.dev>
In-Reply-To: <325881@nixpkgs.nixlore.dev>
References: <325881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325881#issuecomment-2218081986
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325881` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  110 packages built:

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
