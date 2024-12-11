From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] linuxPackages_latest.broadcom_sta: add patch to compile on Kernel 6.12
Date: Wed, 11 Dec 2024 20:04:24 +0000
Message-ID: <361661.c2536998168@nixpkgs.nixlore.dev>
In-Reply-To: <361661@nixpkgs.nixlore.dev>
References: <361661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361661#issuecomment-2536998168
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.broadcom_sta
- linuxPackages_5_4_hardened.broadcom_sta

  :x: 1 package failed to build:

- linuxPackages_lqx.broadcom_sta (linuxKernel.packages.linux_lqx.broadcom_sta)

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.broadcom_sta
- linuxPackages_5_10_hardened.broadcom_sta (linuxKernel.packages.linux_5_10_hardened.broadcom_sta)
- linuxKernel.packages.linux_5_15.broadcom_sta
- linuxPackages_5_15_hardened.broadcom_sta (linuxKernel.packages.linux_5_15_hardened.broadcom_sta)
- linuxKernel.packages.linux_5_4.broadcom_sta
- linuxKernel.packages.linux_6_1.broadcom_sta
- linuxKernel.packages.linux_6_11.broadcom_sta
- linuxPackages_6_11_hardened.broadcom_sta (linuxKernel.packages.linux_6_11_hardened.broadcom_sta)
- linuxPackages_latest.broadcom_sta (linuxKernel.packages.linux_6_12.broadcom_sta)
- linuxPackages_6_1_hardened.broadcom_sta (linuxKernel.packages.linux_6_1_hardened.broadcom_sta)
- linuxPackages.broadcom_sta (linuxKernel.packages.linux_6_6.broadcom_sta)
- linuxPackages_hardened.broadcom_sta (linuxPackages_6_6_hardened.broadcom_sta)
- linuxPackages_latest-libre.broadcom_sta (linuxKernel.packages.linux_latest_libre.broadcom_sta)
- linuxPackages-libre.broadcom_sta (linuxKernel.packages.linux_libre.broadcom_sta)
- linuxPackages_xanmod.broadcom_sta (linuxKernel.packages.linux_xanmod.broadcom_sta)
- linuxPackages_xanmod_latest.broadcom_sta (linuxKernel.packages.linux_xanmod_latest.broadcom_sta ,linuxPackages_xanmod_stable.broadcom_sta)
- linuxPackages_zen.broadcom_sta (linuxKernel.packages.linux_zen.broadcom_sta)

---

This is after linux-libre was fixed in #364053.

linux-lqx is not building because the dependency linux-config is failing. Thus this seems to be unrelated to this PR.
