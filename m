From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 570.133.07 -> 570.144
Date: Sun, 27 Apr 2025 14:40:13 +0000
Message-ID: <402294.c2833491281@nixpkgs.nixlore.dev>
In-Reply-To: <402294@nixpkgs.nixlore.dev>
References: <402294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402294#issuecomment-2833491281
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402294 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest_open

  :x: 17 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11.bin
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_latest_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11
- linuxKernel.packages.linux_latest_libre.nvidia_x11.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_latest_open
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 109 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- gwe
- heroic
- libvibrant
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11
- linuxKernel.packages.linux_6_1.nvidia_x11.bin
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11
- linuxKernel.packages.linux_6_12.nvidia_x11.bin
- linuxKernel.packages.linux_6_12.nvidia_x11.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_13.nvidia_x11
- linuxKernel.packages.linux_6_13.nvidia_x11.bin
- linuxKernel.packages.linux_6_13.nvidia_x11.firmware
- linuxKernel.packages.linux_6_13.nvidia_x11.lib32
- linuxKernel.packages.linux_6_13.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_14.nvidia_x11
- linuxKernel.packages.linux_6_14.nvidia_x11.bin
- linuxKernel.packages.linux_6_14.nvidia_x11.firmware
- linuxKernel.packages.linux_6_14.nvidia_x11.lib32
- linuxKernel.packages.linux_6_14.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11.bin
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_latest_open
- linuxKernel.packages.linux_ham.nvidia_x11
- linuxKernel.packages.linux_ham.nvidia_x11.bin
- linuxKernel.packages.linux_ham.nvidia_x11.firmware
- linuxKernel.packages.linux_ham.nvidia_x11.lib32
- linuxKernel.packages.linux_ham.nvidia_x11_latest_open
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11.bin
- linuxKernel.packages.linux_libre.nvidia_x11.firmware
- linuxKernel.packages.linux_libre.nvidia_x11.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_latest_open
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest_open)
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11.bin
- linuxKernel.packages.linux_zen.nvidia_x11.firmware
- linuxKernel.packages.linux_zen.nvidia_x11.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- monitor
- nvfancontrol
- primus
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin
