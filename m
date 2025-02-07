From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Fri, 07 Feb 2025 13:06:43 +0000
Message-ID: <379118.c2642860578@nixpkgs.nixlore.dev>
In-Reply-To: <379118@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#issuecomment-2642860578
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379118`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nxp-pn5xx
- linuxPackages_5_4_hardened.nxp-pn5xx

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- linuxPackages_latest.nxp-pn5xx (linuxKernel.packages.linux_6_13.nxp-pn5xx)
- linuxPackages_latest-libre.nxp-pn5xx (linuxKernel.packages.linux_latest_libre.nxp-pn5xx)
- linuxPackages_zen.nxp-pn5xx (linuxKernel.packages.linux_zen.nxp-pn5xx)

  :white_check_mark: 19 packages built:

- ifdnfc-nci
- libnfc-nci
- linuxKernel.packages.linux_5_10.nxp-pn5xx
- linuxPackages_5_10_hardened.nxp-pn5xx (linuxKernel.packages.linux_5_10_hardened.nxp-pn5xx)
- linuxKernel.packages.linux_5_15.nxp-pn5xx
- linuxPackages_5_15_hardened.nxp-pn5xx (linuxKernel.packages.linux_5_15_hardened.nxp-pn5xx)
- linuxKernel.packages.linux_5_4.nxp-pn5xx
- linuxKernel.packages.linux_6_1.nxp-pn5xx
- linuxKernel.packages.linux_6_11.nxp-pn5xx
- linuxPackages_6_11_hardened.nxp-pn5xx (linuxKernel.packages.linux_6_11_hardened.nxp-pn5xx)
- linuxPackages.nxp-pn5xx (linuxKernel.packages.linux_6_12.nxp-pn5xx)
- linuxPackages_hardened.nxp-pn5xx (linuxPackages_6_12_hardened.nxp-pn5xx)
- linuxPackages_6_1_hardened.nxp-pn5xx (linuxKernel.packages.linux_6_1_hardened.nxp-pn5xx)
- linuxKernel.packages.linux_6_6.nxp-pn5xx
- linuxPackages_6_6_hardened.nxp-pn5xx (linuxKernel.packages.linux_6_6_hardened.nxp-pn5xx)
- linuxPackages-libre.nxp-pn5xx (linuxKernel.packages.linux_libre.nxp-pn5xx)
- linuxPackages_lqx.nxp-pn5xx (linuxKernel.packages.linux_lqx.nxp-pn5xx)
- linuxPackages_xanmod.nxp-pn5xx (linuxKernel.packages.linux_xanmod.nxp-pn5xx)
- linuxPackages_xanmod_latest.nxp-pn5xx (linuxKernel.packages.linux_xanmod_latest.nxp-pn5xx ,linuxPackages_xanmod_stable.nxp-pn5xx)
