From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 550.40.76 -> 550.40.79
Date: Sat, 26 Oct 2024 10:47:37 +0000
Message-ID: <351412.c2439487376@nixpkgs.nixlore.dev>
In-Reply-To: <351412@nixpkgs.nixlore.dev>
References: <351412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351412#issuecomment-2439487376
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 351412 --checkout commit`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta_open

  :x: 15 packages failed to build:

- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta_open)

  :white_check_mark: 70 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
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
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_11.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_11.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_11.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_11.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_11.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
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
