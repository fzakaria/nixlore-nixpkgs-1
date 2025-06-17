From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 575.57.08 -> 575.64
Date: Tue, 17 Jun 2025 20:36:35 +0000
Message-ID: <417626.c2981762114@nixpkgs.nixlore.dev>
In-Reply-To: <417626@nixpkgs.nixlore.dev>
References: <417626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417626#issuecomment-2981762114
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417626 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `6a6d39847a476b9aec6b132e72069cc470b5557b`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_libre.nvidia_x11_beta
- linuxKernel.packages.linux_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_beta_open

  :white_check_mark: 111 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_6_13.nvidia_x11_beta
- linuxKernel.packages.linux_6_13.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_13.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_13.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_13.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_13_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_14.nvidia_x11_beta
- linuxKernel.packages.linux_6_14.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_14.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_14.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_14.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_14_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_14_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_14_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_14_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_14_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_15.nvidia_x11_beta
- linuxKernel.packages.linux_6_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_ham.nvidia_x11_beta
- linuxKernel.packages.linux_ham.nvidia_x11_beta.bin
- linuxKernel.packages.linux_ham.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_ham.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_ham.nvidia_x11_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11_beta
- linuxKernel.packages.linux_zen.nvidia_x11_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- nixpkgs-manual
