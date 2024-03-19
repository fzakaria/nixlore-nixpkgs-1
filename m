From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 535.154.05 -> 550.67
Date: Tue, 19 Mar 2024 18:41:35 +0000
Message-ID: <297237.c2007886395@nixpkgs.nixlore.dev>
In-Reply-To: <297237@nixpkgs.nixlore.dev>
References: <297237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297237#issuecomment-2007886395
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297237` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- linuxKernel.packages.linux_4_19_hardened.nvidia_x11
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open

  113 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- gwe
- heroic
- libvibrant
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11.bin
- linuxKernel.packages.linux_4_19.nvidia_x11.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11.bin
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11
- linuxKernel.packages.linux_6_1.nvidia_x11.bin
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11.bin
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_6_7.nvidia_x11
- linuxKernel.packages.linux_6_7.nvidia_x11.bin
- linuxKernel.packages.linux_6_7.nvidia_x11.firmware
- linuxKernel.packages.linux_6_7.nvidia_x11.lib32
- linuxKernel.packages.linux_6_7.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_7_hardened.nvidia_x11
- linuxKernel.packages.linux_6_7_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_7_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_7_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_7_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_8.nvidia_x11
- linuxKernel.packages.linux_6_8.nvidia_x11.bin
- linuxKernel.packages.linux_6_8.nvidia_x11.firmware
- linuxKernel.packages.linux_6_8.nvidia_x11.lib32
- linuxKernel.packages.linux_6_8.nvidia_x11_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11
- linuxKernel.packages.linux_latest_libre.nvidia_x11.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11.bin
- linuxKernel.packages.linux_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11.bin
- linuxKernel.packages.linux_zen.nvidia_x11.firmware
- linuxKernel.packages.linux_zen.nvidia_x11.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- mangohud
- mangohud.doc
- mangohud.man
- monitor
- nvfancontrol
- psensor
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xpraWithNvenc
- xpraWithNvenc.dist
