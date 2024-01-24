From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8812au: fix build by bumping to unstable-2024-01-19
Date: Wed, 24 Jan 2024 00:31:34 +0000
Message-ID: <283325.r1840168953@nixpkgs.nixlore.dev>
In-Reply-To: <283325@nixpkgs.nixlore.dev>
References: <283325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283325#pullrequestreview-1840168953
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff: https://github.com/morrownr/8812au-20210629/compare/b5f4e6e894eca8fea38661e2fc22a2570e0274ad...3b921c0beda8583c1d2d1b0b7e4692d11e7ea772

Result of `nixpkgs-review pr 283325` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- linuxKernel.packages.linux_4_19.rtl8812au
- linuxPackages_4_19_hardened.rtl8812au (linuxKernel.packages.linux_4_19_hardened.rtl8812au)
- linuxKernel.packages.linux_5_10.rtl8812au
- linuxPackages_5_10_hardened.rtl8812au (linuxKernel.packages.linux_5_10_hardened.rtl8812au)
- linuxKernel.packages.linux_5_15.rtl8812au
- linuxPackages_5_15_hardened.rtl8812au (linuxKernel.packages.linux_5_15_hardened.rtl8812au)
- linuxKernel.packages.linux_5_4.rtl8812au
- linuxPackages_5_4_hardened.rtl8812au (linuxKernel.packages.linux_5_4_hardened.rtl8812au)
- linuxPackages.rtl8812au (linuxKernel.packages.linux_6_1.rtl8812au)
- linuxPackages_hardened.rtl8812au (linuxPackages_6_1_hardened.rtl8812au)
- linuxKernel.packages.linux_6_5.rtl8812au
- linuxPackages_6_5_hardened.rtl8812au (linuxKernel.packages.linux_6_5_hardened.rtl8812au)
- linuxKernel.packages.linux_6_6.rtl8812au
- linuxPackages_6_6_hardened.rtl8812au (linuxKernel.packages.linux_6_6_hardened.rtl8812au)
- linuxPackages_latest.rtl8812au (linuxKernel.packages.linux_6_7.rtl8812au)
- linuxPackages_latest-libre.rtl8812au (linuxKernel.packages.linux_latest_libre.rtl8812au)
- linuxPackages-libre.rtl8812au (linuxKernel.packages.linux_libre.rtl8812au)
- linuxPackages_lqx.rtl8812au (linuxKernel.packages.linux_lqx.rtl8812au)
- linuxPackages_xanmod.rtl8812au (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod_latest.rtl8812au (linuxKernel.packages.linux_xanmod_latest.rtl8812au ,linuxPackages_xanmod_stable.rtl8812au)
- linuxPackages_zen.rtl8812au (linuxKernel.packages.linux_zen.rtl8812au)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
