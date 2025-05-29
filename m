From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: fix for linux 6.15
Date: Thu, 29 May 2025 14:29:45 +0000
Message-ID: <412064.c2919586699@nixpkgs.nixlore.dev>
In-Reply-To: <412064@nixpkgs.nixlore.dev>
References: <412064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412064#issuecomment-2919586699
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412064`
Commit: `91eff13098275cd1f121e23cb74a81ca196d7bca`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 96 packages built:

- gwe
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11, linuxPackages_5_10_hardened.nvidia_x11_latest, linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin, linuxPackages_5_10_hardened.nvidia_x11_latest.bin, linuxPackages_5_10_hardened.nvidia_x11_production.bin)
- linuxPackages_5_10_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware, linuxPackages_5_10_hardened.nvidia_x11_latest.firmware, linuxPackages_5_10_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_10_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32, linuxPackages_5_10_hardened.nvidia_x11_latest.lib32, linuxPackages_5_10_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_latest, linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11, linuxPackages_5_15_hardened.nvidia_x11_latest, linuxPackages_5_15_hardened.nvidia_x11_production)
- linuxPackages_5_15_hardened.nvidia_x11.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin, linuxPackages_5_15_hardened.nvidia_x11_latest.bin, linuxPackages_5_15_hardened.nvidia_x11_production.bin)
- linuxPackages_5_15_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware, linuxPackages_5_15_hardened.nvidia_x11_latest.firmware, linuxPackages_5_15_hardened.nvidia_x11_production.firmware)
- linuxPackages_5_15_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32, linuxPackages_5_15_hardened.nvidia_x11_latest.lib32, linuxPackages_5_15_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_latest, linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32 (linuxKernel.packages.linux_5_4.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_latest, linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxPackages.nvidia_x11_latest.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxPackages.nvidia_x11_latest.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11.lib32, linuxPackages.nvidia_x11_latest.lib32, linuxPackages.nvidia_x11_production.lib32)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_6_12_hardened.nvidia_x11, linuxPackages_hardened.nvidia_x11_latest, linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11.bin (linuxPackages_6_12_hardened.nvidia_x11.bin, linuxPackages_hardened.nvidia_x11_latest.bin, linuxPackages_hardened.nvidia_x11_production.bin)
- linuxPackages_hardened.nvidia_x11.firmware (linuxPackages_6_12_hardened.nvidia_x11.firmware, linuxPackages_hardened.nvidia_x11_latest.firmware, linuxPackages_hardened.nvidia_x11_production.firmware)
- linuxPackages_hardened.nvidia_x11.lib32 (linuxPackages_6_12_hardened.nvidia_x11.lib32, linuxPackages_hardened.nvidia_x11_latest.lib32, linuxPackages_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_13.nvidia_x11 (linuxKernel.packages.linux_6_13.nvidia_x11_latest, linuxKernel.packages.linux_6_13.nvidia_x11_production)
- linuxKernel.packages.linux_6_13.nvidia_x11.bin (linuxKernel.packages.linux_6_13.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_13.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_13.nvidia_x11.firmware (linuxKernel.packages.linux_6_13.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_13.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_13.nvidia_x11.lib32 (linuxKernel.packages.linux_6_13.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_13.nvidia_x11_production.lib32)
- linuxPackages_6_13_hardened.nvidia_x11 (linuxKernel.packages.linux_6_13_hardened.nvidia_x11, linuxPackages_6_13_hardened.nvidia_x11_latest, linuxPackages_6_13_hardened.nvidia_x11_production)
- linuxPackages_6_13_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.bin, linuxPackages_6_13_hardened.nvidia_x11_latest.bin, linuxPackages_6_13_hardened.nvidia_x11_production.bin)
- linuxPackages_6_13_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.firmware, linuxPackages_6_13_hardened.nvidia_x11_latest.firmware, linuxPackages_6_13_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_13_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_13_hardened.nvidia_x11.lib32, linuxPackages_6_13_hardened.nvidia_x11_latest.lib32, linuxPackages_6_13_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_14.nvidia_x11 (linuxKernel.packages.linux_6_14.nvidia_x11_latest, linuxKernel.packages.linux_6_14.nvidia_x11_production)
- linuxKernel.packages.linux_6_14.nvidia_x11.bin (linuxKernel.packages.linux_6_14.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_14.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_14.nvidia_x11.firmware (linuxKernel.packages.linux_6_14.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_14.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_14.nvidia_x11.lib32 (linuxKernel.packages.linux_6_14.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_14.nvidia_x11_production.lib32)
- linuxPackages_6_14_hardened.nvidia_x11 (linuxKernel.packages.linux_6_14_hardened.nvidia_x11, linuxPackages_6_14_hardened.nvidia_x11_latest, linuxPackages_6_14_hardened.nvidia_x11_production)
- linuxPackages_6_14_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.bin, linuxPackages_6_14_hardened.nvidia_x11_latest.bin, linuxPackages_6_14_hardened.nvidia_x11_production.bin)
- linuxPackages_6_14_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.firmware, linuxPackages_6_14_hardened.nvidia_x11_latest.firmware, linuxPackages_6_14_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_14_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_14_hardened.nvidia_x11.lib32, linuxPackages_6_14_hardened.nvidia_x11_latest.lib32, linuxPackages_6_14_hardened.nvidia_x11_production.lib32)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_15.nvidia_x11, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_15.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_15.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_15.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_latest.lib32, linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_6_1_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11, linuxPackages_6_1_hardened.nvidia_x11_latest, linuxPackages_6_1_hardened.nvidia_x11_production)
- linuxPackages_6_1_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin, linuxPackages_6_1_hardened.nvidia_x11_latest.bin, linuxPackages_6_1_hardened.nvidia_x11_production.bin)
- linuxPackages_6_1_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware, linuxPackages_6_1_hardened.nvidia_x11_latest.firmware, linuxPackages_6_1_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_1_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32, linuxPackages_6_1_hardened.nvidia_x11_latest.lib32, linuxPackages_6_1_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32)
- linuxPackages_6_6_hardened.nvidia_x11 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11, linuxPackages_6_6_hardened.nvidia_x11_latest, linuxPackages_6_6_hardened.nvidia_x11_production)
- linuxPackages_6_6_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin, linuxPackages_6_6_hardened.nvidia_x11_latest.bin, linuxPackages_6_6_hardened.nvidia_x11_production.bin)
- linuxPackages_6_6_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware, linuxPackages_6_6_hardened.nvidia_x11_latest.firmware, linuxPackages_6_6_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_6_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32, linuxPackages_6_6_hardened.nvidia_x11_latest.lib32, linuxPackages_6_6_hardened.nvidia_x11_production.lib32)
- linuxPackages_ham.nvidia_x11 (linuxKernel.packages.linux_ham.nvidia_x11, linuxPackages_ham.nvidia_x11_latest, linuxPackages_ham.nvidia_x11_production)
- linuxPackages_ham.nvidia_x11.bin (linuxKernel.packages.linux_ham.nvidia_x11.bin, linuxPackages_ham.nvidia_x11_latest.bin, linuxPackages_ham.nvidia_x11_production.bin)
- linuxPackages_ham.nvidia_x11.firmware (linuxKernel.packages.linux_ham.nvidia_x11.firmware, linuxPackages_ham.nvidia_x11_latest.firmware, linuxPackages_ham.nvidia_x11_production.firmware)
- linuxPackages_ham.nvidia_x11.lib32 (linuxKernel.packages.linux_ham.nvidia_x11.lib32, linuxPackages_ham.nvidia_x11_latest.lib32, linuxPackages_ham.nvidia_x11_production.lib32)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11, linuxPackages_latest-libre.nvidia_x11_latest, linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11.bin, linuxPackages_latest-libre.nvidia_x11_latest.bin, linuxPackages_latest-libre.nvidia_x11_production.bin)
- linuxPackages_latest-libre.nvidia_x11.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11.firmware, linuxPackages_latest-libre.nvidia_x11_latest.firmware, linuxPackages_latest-libre.nvidia_x11_production.firmware)
- linuxPackages_latest-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11.lib32, linuxPackages_latest-libre.nvidia_x11_latest.lib32, linuxPackages_latest-libre.nvidia_x11_production.lib32)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11, linuxPackages-libre.nvidia_x11_latest, linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11.bin (linuxKernel.packages.linux_libre.nvidia_x11.bin, linuxPackages-libre.nvidia_x11_latest.bin, linuxPackages-libre.nvidia_x11_production.bin)
- linuxPackages-libre.nvidia_x11.firmware (linuxKernel.packages.linux_libre.nvidia_x11.firmware, linuxPackages-libre.nvidia_x11_latest.firmware, linuxPackages-libre.nvidia_x11_production.firmware)
- linuxPackages-libre.nvidia_x11.lib32 (linuxKernel.packages.linux_libre.nvidia_x11.lib32, linuxPackages-libre.nvidia_x11_latest.lib32, linuxPackages-libre.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11, linuxPackages_lqx.nvidia_x11_latest, linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin, linuxPackages_lqx.nvidia_x11_latest.bin, linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware, linuxPackages_lqx.nvidia_x11_latest.firmware, linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32, linuxPackages_lqx.nvidia_x11_latest.lib32, linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_latest, linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_latest.bin, linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_latest.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_latest.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_latest.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_latest.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_latest.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_latest.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_latest.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_latest.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_latest.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_latest.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_latest.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous "fgets" (declared at line 654 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s, int __n,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous "fread" (declared at line 728 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __ptr,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous "fgets_unlocked" (declared at line 677 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous "fread_unlocked" (declared at line 756 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of "fs/share/xpra/cuda/BGRA_to_RGBAP.cu".

failed to rebuild the cuda kernels ['XRGB_to_NV12', 'XRGB_to_YUV444', 'BGRX_to_NV12', 'BGRX_to_YUV444', 'BGRX_to_RGB', 'RGBX_to_RGB', 'RGBA_to_RGBAP', 'BGRA_to_RGBAP']</pre>
