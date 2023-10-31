From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 535.113.01 -> 535.129.03
Date: Tue, 31 Oct 2023 17:35:22 +0000
Message-ID: <264592.c1787676567@nixpkgs.nixlore.dev>
In-Reply-To: <264592@nixpkgs.nixlore.dev>
References: <264592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264592#issuecomment-1787676567
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264592` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- heroic
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11_production
- linuxKernel.packages.linux_6_6.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6.nvidia_x11_stable_open

  107 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- gwe
- linuxKernel.packages.linux_4_19.nvidia_x11 (linuxKernel.packages.linux_4_19.nvidia_x11_production)
- linuxKernel.packages.linux_4_19.nvidia_x11.bin (linuxKernel.packages.linux_4_19.nvidia_x11_production.bin)
- linuxKernel.packages.linux_4_19.nvidia_x11.firmware (linuxKernel.packages.linux_4_19.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_4_19.nvidia_x11.lib32 (linuxKernel.packages.linux_4_19.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_4_19.nvidia_x11_stable_open (linuxKernel.packages.linux_4_19.nvidia_x11_production_open)
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11 ,linuxPackages_4_19_hardened.nvidia_x11_production)
- linuxPackages_4_19_hardened.nvidia_x11.bin (linuxKernel.packages.linux_4_19_hardened.nvidia_x11.bin ,linuxPackages_4_19_hardened.nvidia_x11_production.bin)
- linuxPackages_4_19_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_4_19_hardened.nvidia_x11.firmware ,linuxPackages_4_19_hardened.nvidia_x11_production.firmware)
- linuxPackages_4_19_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11.lib32 ,linuxPackages_4_19_hardened.nvidia_x11_production.lib32)
- linuxPackages_4_19_hardened.nvidia_x11_stable_open (linuxPackages_4_19_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_10.nvidia_x11_stable_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11 ,linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin ,linuxPackages_5_10_hardened.nvidia_x11_production.bin)
- linuxPackages_5_10_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware ,linuxPackages_5_10_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_10_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32 ,linuxPackages_5_10_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_stable_open (linuxPackages_5_10_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11_stable_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11 ,linuxPackages_5_15_hardened.nvidia_x11_production)
- linuxPackages_5_15_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin ,linuxPackages_5_15_hardened.nvidia_x11_production.bin)
- linuxPackages_5_15_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware ,linuxPackages_5_15_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_15_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32 ,linuxPackages_5_15_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_stable_open (linuxPackages_5_15_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32 (linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_4.nvidia_x11_stable_open (linuxKernel.packages.linux_5_4.nvidia_x11_production_open)
- linuxPackages_5_4_hardened.nvidia_x11 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11 ,linuxPackages_5_4_hardened.nvidia_x11_production)
- linuxPackages_5_4_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin ,linuxPackages_5_4_hardened.nvidia_x11_production.bin)
- linuxPackages_5_4_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware ,linuxPackages_5_4_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_4_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32 ,linuxPackages_5_4_hardened.nvidia_x11_production.lib32)
- linuxPackages_5_4_hardened.nvidia_x11_stable_open (linuxPackages_5_4_hardened.nvidia_x11_production_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11 ,linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11.bin ,linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11.firmware ,linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11.lib32 ,linuxPackages.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11_stable_open (linuxPackages.nvidia_x11_production_open)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_6_1_hardened.nvidia_x11 ,linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11.bin (linuxPackages_6_1_hardened.nvidia_x11.bin ,linuxPackages_hardened.nvidia_x11_production.bin)
- linuxPackages_hardened.nvidia_x11.firmware (linuxPackages_6_1_hardened.nvidia_x11.firmware ,linuxPackages_hardened.nvidia_x11_production.firmware)
- linuxPackages_hardened.nvidia_x11.lib32 (linuxPackages_6_1_hardened.nvidia_x11.lib32 ,linuxPackages_hardened.nvidia_x11_production.lib32)
- linuxPackages_hardened.nvidia_x11_stable_open (linuxPackages_6_1_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_5.nvidia_x11 ,linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_5.nvidia_x11.bin ,linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_5.nvidia_x11.firmware ,linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_5.nvidia_x11.lib32 ,linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_latest.nvidia_x11_stable_open (linuxPackages_latest.nvidia_x11_production_open)
- linuxPackages_6_5_hardened.nvidia_x11 (linuxKernel.packages.linux_6_5_hardened.nvidia_x11 ,linuxPackages_6_5_hardened.nvidia_x11_production)
- linuxPackages_6_5_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_5_hardened.nvidia_x11.bin ,linuxPackages_6_5_hardened.nvidia_x11_production.bin)
- linuxPackages_6_5_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_5_hardened.nvidia_x11.firmware ,linuxPackages_6_5_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_5_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_5_hardened.nvidia_x11.lib32 ,linuxPackages_6_5_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_5_hardened.nvidia_x11_stable_open (linuxPackages_6_5_hardened.nvidia_x11_production_open)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11 ,linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin ,linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware ,linuxPackages_latest-libre.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32 ,linuxPackages_latest-libre.nvidia_x11_production.lib32)
- linuxPackages_latest-libre.nvidia_x11_stable_open (linuxPackages_latest-libre.nvidia_x11_production_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11 ,linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin ,linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware ,linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_libre.nvidia_x11.lib32 ,linuxPackages-libre.nvidia_x11_production.lib32)
- linuxPackages-libre.nvidia_x11_stable_open (linuxPackages-libre.nvidia_x11_production_open)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11 ,linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin ,linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware ,linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32 ,linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_stable_open (linuxPackages_lqx.nvidia_x11_production_open)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11 ,linuxPackages_testing_bcachefs.nvidia_x11_production)
- linuxPackages_testing_bcachefs.nvidia_x11.bin (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.bin ,linuxPackages_testing_bcachefs.nvidia_x11_production.bin)
- linuxPackages_testing_bcachefs.nvidia_x11.firmware (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.firmware ,linuxPackages_testing_bcachefs.nvidia_x11_production.firmware)
- linuxPackages_testing_bcachefs.nvidia_x11.lib32 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.lib32 ,linuxPackages_testing_bcachefs.nvidia_x11_production.lib32)
- linuxPackages_testing_bcachefs.nvidia_x11_stable_open (linuxPackages_testing_bcachefs.nvidia_x11_production_open)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11 ,linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin ,linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware ,linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32 ,linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_stable_open (linuxPackages_xanmod.nvidia_x11_production_open)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11 ,linuxPackages_xanmod_latest.nvidia_x11_production ,linuxPackages_xanmod_stable.nvidia_x11 ,linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin ,linuxPackages_xanmod_latest.nvidia_x11_production.bin ,linuxPackages_xanmod_stable.nvidia_x11.bin ,linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware ,linuxPackages_xanmod_latest.nvidia_x11_production.firmware ,linuxPackages_xanmod_stable.nvidia_x11.firmware ,linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 ,linuxPackages_xanmod_latest.nvidia_x11_production.lib32 ,linuxPackages_xanmod_stable.nvidia_x11.lib32 ,linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_stable_open (linuxPackages_xanmod_latest.nvidia_x11_production_open ,linuxPackages_xanmod_stable.nvidia_x11_production_open ,linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11 ,linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin ,linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware ,linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32 ,linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_stable_open (linuxPackages_zen.nvidia_x11_production_open)
- mangohud
- mangohud.doc
- mangohud.man
- monitor
- nvfancontrol
- psensor
- xpraWithNvenc
- xpraWithNvenc.dist
