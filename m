From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 30 Jun 2025 05:23:47 +0000
Message-ID: <421163.c3017844059@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3017844059
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `670d851f169153f6f2aa3c7ea35aa896cad3e77f`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.broadcom_sta

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.broadcom_sta
- linuxKernel.packages.linux_libre.broadcom_sta

  :white_check_mark: 20 packages built:

- linuxKernel.packages.linux_5_10_hardened.broadcom_sta
- linuxKernel.packages.linux_5_15.broadcom_sta
- linuxKernel.packages.linux_5_15_hardened.broadcom_sta
- linuxKernel.packages.linux_5_4.broadcom_sta
- linuxKernel.packages.linux_6_1.broadcom_sta
- linuxKernel.packages.linux_6_12.broadcom_sta
- linuxKernel.packages.linux_hardened.broadcom_sta (linuxKernel.packages.linux_6_12_hardened.broadcom_sta)
- linuxKernel.packages.linux_6_13.broadcom_sta
- linuxKernel.packages.linux_6_13_hardened.broadcom_sta
- linuxKernel.packages.linux_6_14.broadcom_sta
- linuxKernel.packages.linux_6_14_hardened.broadcom_sta
- linuxKernel.packages.linux_6_15.broadcom_sta
- linuxKernel.packages.linux_6_1_hardened.broadcom_sta
- linuxKernel.packages.linux_6_6.broadcom_sta
- linuxKernel.packages.linux_6_6_hardened.broadcom_sta
- linuxKernel.packages.linux_latest_libre.broadcom_sta
- linuxKernel.packages.linux_lqx.broadcom_sta
- linuxKernel.packages.linux_xanmod.broadcom_sta
- linuxKernel.packages.linux_xanmod_latest.broadcom_sta (linuxKernel.packages.linux_xanmod_stable.broadcom_sta)
- linuxKernel.packages.linux_zen.broadcom_sta

---

I believe the two failures are just from failing to build the kernels themselves and isn't related to this change.
