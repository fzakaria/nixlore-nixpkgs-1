From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 570.123.07 -> 570.123.11
Date: Tue, 06 May 2025 18:13:29 +0000
Message-ID: <404693.c2855499319@nixpkgs.nixlore.dev>
In-Reply-To: <404693@nixpkgs.nixlore.dev>
References: <404693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404693#issuecomment-2855499319
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404693 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta_open

  :x: 10 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open

  :white_check_mark: 95 packages built:

- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open
