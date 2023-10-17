From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 535.43.02 -> 545.23.06
Date: Tue, 17 Oct 2023 18:11:45 +0000
Message-ID: <261675.c1766922164@nixpkgs.nixlore.dev>
In-Reply-To: <261675@nixpkgs.nixlore.dev>
References: <261675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261675#issuecomment-1766922164
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261675` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  126 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_beta
- linuxKernel.packages.linux_4_14.nvidia_x11_beta.bin
- linuxKernel.packages.linux_4_14.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_4_14.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_14.nvidia_x11_production_open
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_4_19.nvidia_x11_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_beta.bin
- linuxKernel.packages.linux_4_19.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19.nvidia_x11_production_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_production_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1.nvidia_x11_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_production_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_5.nvidia_x11_beta
- linuxKernel.packages.linux_6_5.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_5.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_5.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_5.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_5.nvidia_x11_production_open
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_libre.nvidia_x11_beta
- linuxKernel.packages.linux_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_lqx.nvidia_x11_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_production_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11_beta
- linuxKernel.packages.linux_zen.nvidia_x11_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
