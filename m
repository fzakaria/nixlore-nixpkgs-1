From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Tue, 21 May 2024 21:57:45 +0000
Message-ID: <313440.c2123506253@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2123506253
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313440` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  105 packages built:

- linuxKernel.packages.linux_4_19.nvidia_x11_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_beta.bin
- linuxKernel.packages.linux_4_19.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxPackages_4_19_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta)
- linuxPackages_4_19_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta.bin)
- linuxPackages_4_19_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta.firmware)
- linuxPackages_4_19_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta.lib32)
- linuxPackages_4_19_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxPackages_5_10_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta)
- linuxPackages_5_10_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.bin)
- linuxPackages_5_10_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.firmware)
- linuxPackages_5_10_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxPackages_5_15_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta)
- linuxPackages_5_15_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.bin)
- linuxPackages_5_15_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.firmware)
- linuxPackages_5_15_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxPackages_5_4_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta)
- linuxPackages_5_4_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.bin)
- linuxPackages_5_4_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.firmware)
- linuxPackages_5_4_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.lib32)
- linuxPackages_5_4_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxPackages_6_1_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta)
- linuxPackages_6_1_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.bin)
- linuxPackages_6_1_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.firmware)
- linuxPackages_6_1_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.lib32)
- linuxPackages_6_1_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open)
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_6_6.nvidia_x11_beta)
- linuxPackages.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin)
- linuxPackages.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware)
- linuxPackages.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_beta_open)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_6_6_hardened.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_beta.bin (linuxPackages_6_6_hardened.nvidia_x11_beta.bin)
- linuxPackages_hardened.nvidia_x11_beta.firmware (linuxPackages_6_6_hardened.nvidia_x11_beta.firmware)
- linuxPackages_hardened.nvidia_x11_beta.lib32 (linuxPackages_6_6_hardened.nvidia_x11_beta.lib32)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_6_6_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_6_8.nvidia_x11_beta
- linuxKernel.packages.linux_6_8.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_8.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_8.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_8.nvidia_x11_beta_open
- linuxPackages_6_8_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_8_hardened.nvidia_x11_beta)
- linuxPackages_6_8_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_8_hardened.nvidia_x11_beta.bin)
- linuxPackages_6_8_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_8_hardened.nvidia_x11_beta.firmware)
- linuxPackages_6_8_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_8_hardened.nvidia_x11_beta.lib32)
- linuxPackages_6_8_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_8_hardened.nvidia_x11_beta_open)
- linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_6_9.nvidia_x11_beta)
- linuxPackages_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_9.nvidia_x11_beta.bin)
- linuxPackages_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_9.nvidia_x11_beta.firmware)
- linuxPackages_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_9.nvidia_x11_beta.lib32)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_9.nvidia_x11_beta_open)
- linuxPackages_latest-libre.nvidia_x11_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta)
- linuxPackages_latest-libre.nvidia_x11_beta.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.bin)
- linuxPackages_latest-libre.nvidia_x11_beta.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.firmware)
- linuxPackages_latest-libre.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.lib32)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open)
- linuxPackages-libre.nvidia_x11_beta (linuxKernel.packages.linux_libre.nvidia_x11_beta)
- linuxPackages-libre.nvidia_x11_beta.bin (linuxKernel.packages.linux_libre.nvidia_x11_beta.bin)
- linuxPackages-libre.nvidia_x11_beta.firmware (linuxKernel.packages.linux_libre.nvidia_x11_beta.firmware)
- linuxPackages-libre.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_libre.nvidia_x11_beta.lib32)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta)
- linuxPackages_lqx.nvidia_x11_beta.bin (linuxKernel.packages.linux_lqx.nvidia_x11_beta.bin)
- linuxPackages_lqx.nvidia_x11_beta.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_beta.firmware)
- linuxPackages_lqx.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_beta.lib32)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta)
- linuxPackages_xanmod.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin)
- linuxPackages_xanmod.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta ,linuxPackages_xanmod_stable.nvidia_x11_beta)
- linuxPackages_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin ,linuxPackages_xanmod_stable.nvidia_x11_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware ,linuxPackages_xanmod_stable.nvidia_x11_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32 ,linuxPackages_xanmod_stable.nvidia_x11_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open ,linuxPackages_xanmod_stable.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_beta.bin)
- linuxPackages_zen.nvidia_x11_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware)
- linuxPackages_zen.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
