From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2023.3 -> 2024.0
Date: Tue, 06 Feb 2024 16:01:14 +0000
Message-ID: <286737.r1865653135@nixpkgs.nixlore.dev>
In-Reply-To: <286737@nixpkgs.nixlore.dev>
References: <286737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286737#pullrequestreview-1865653135
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hardened kernels continue to not build (that's fine).

Result of `nixpkgs-review pr 286737` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- linuxPackages_4_19_hardened.batman_adv (linuxKernel.packages.linux_4_19_hardened.batman_adv)
- linuxPackages_5_10_hardened.batman_adv (linuxKernel.packages.linux_5_10_hardened.batman_adv)
- linuxPackages_5_4_hardened.batman_adv (linuxKernel.packages.linux_5_4_hardened.batman_adv)

  21 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_4_19.batman_adv
- linuxKernel.packages.linux_5_10.batman_adv
- linuxKernel.packages.linux_5_15.batman_adv
- linuxPackages_5_15_hardened.batman_adv (linuxKernel.packages.linux_5_15_hardened.batman_adv)
- linuxKernel.packages.linux_5_4.batman_adv
- linuxPackages.batman_adv (linuxKernel.packages.linux_6_1.batman_adv)
- linuxPackages_hardened.batman_adv (linuxPackages_6_1_hardened.batman_adv)
- linuxKernel.packages.linux_6_5.batman_adv
- linuxPackages_6_5_hardened.batman_adv (linuxKernel.packages.linux_6_5_hardened.batman_adv)
- linuxKernel.packages.linux_6_6.batman_adv
- linuxPackages_6_6_hardened.batman_adv (linuxKernel.packages.linux_6_6_hardened.batman_adv)
- linuxPackages_latest.batman_adv (linuxKernel.packages.linux_6_7.batman_adv)
- linuxPackages_6_7_hardened.batman_adv (linuxKernel.packages.linux_6_7_hardened.batman_adv)
- linuxPackages_latest-libre.batman_adv (linuxKernel.packages.linux_latest_libre.batman_adv)
- linuxPackages-libre.batman_adv (linuxKernel.packages.linux_libre.batman_adv)
- linuxPackages_lqx.batman_adv (linuxKernel.packages.linux_lqx.batman_adv)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv ,linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
