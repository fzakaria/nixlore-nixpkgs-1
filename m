From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821au: unstable-2023-07-23 -> unstable-2024-03-16
Date: Wed, 17 Apr 2024 15:53:24 +0000
Message-ID: <296417.c2061628950@nixpkgs.nixlore.dev>
In-Reply-To: <296417@nixpkgs.nixlore.dev>
References: <296417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296417#issuecomment-2061628950
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296417` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_7.rtl8821au
- linuxKernel.packages.linux_6_7_hardened.rtl8821au
- linuxPackages_6_7_hardened.rtl8821au

  2 packages failed to build:

- linuxPackages_latest-libre.rtl8821au (linuxKernel.packages.linux_latest_libre.rtl8821au)
- linuxPackages-libre.rtl8821au (linuxKernel.packages.linux_libre.rtl8821au)

  17 packages built:

- linuxKernel.packages.linux_4_19.rtl8821au
- linuxPackages_4_19_hardened.rtl8821au (linuxKernel.packages.linux_4_19_hardened.rtl8821au)
- linuxKernel.packages.linux_5_10.rtl8821au
- linuxPackages_5_10_hardened.rtl8821au (linuxKernel.packages.linux_5_10_hardened.rtl8821au)
- linuxKernel.packages.linux_5_15.rtl8821au
- linuxPackages_5_15_hardened.rtl8821au (linuxKernel.packages.linux_5_15_hardened.rtl8821au)
- linuxKernel.packages.linux_5_4.rtl8821au
- linuxPackages_5_4_hardened.rtl8821au (linuxKernel.packages.linux_5_4_hardened.rtl8821au)
- linuxKernel.packages.linux_6_1.rtl8821au
- linuxPackages_6_1_hardened.rtl8821au (linuxKernel.packages.linux_6_1_hardened.rtl8821au)
- linuxPackages.rtl8821au (linuxKernel.packages.linux_6_6.rtl8821au)
- linuxPackages_hardened.rtl8821au (linuxPackages_6_6_hardened.rtl8821au)
- linuxPackages_latest.rtl8821au (linuxKernel.packages.linux_6_8.rtl8821au)
- linuxPackages_lqx.rtl8821au (linuxKernel.packages.linux_lqx.rtl8821au)
- linuxPackages_xanmod.rtl8821au (linuxKernel.packages.linux_xanmod.rtl8821au)
- linuxPackages_xanmod_latest.rtl8821au (linuxKernel.packages.linux_xanmod_latest.rtl8821au ,linuxPackages_xanmod_stable.rtl8821au)
- linuxPackages_zen.rtl8821au (linuxKernel.packages.linux_zen.rtl8821au)

`linuxPackages_latest-libre.rtl8821au` fails on hydra, `linuxPackages-libre.rtl8821au` does not but fails due to `linux-libre` (6.6.27) failing to build. I tried twice and assume it is a OOM issue. LGTM
