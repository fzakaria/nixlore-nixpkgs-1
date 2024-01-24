From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: unstable-2023-09-24 -> unstable-2023-11-29
Date: Wed, 24 Jan 2024 00:38:22 +0000
Message-ID: <281172.r1840173759@nixpkgs.nixlore.dev>
In-Reply-To: <281172@nixpkgs.nixlore.dev>
References: <281172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281172#pullrequestreview-1840173759
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff: https://github.com/morrownr/88x2bu-20210702/compare/888ba1b309e6258a736ef5c37a68836cd0ea5517...cd2b6cbd9c8fbfebee8a1f28fab8e4434450456c

Result of `nixpkgs-review pr 281172` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- linuxKernel.packages.linux_4_19.rtl88x2bu
- linuxPackages_4_19_hardened.rtl88x2bu (linuxKernel.packages.linux_4_19_hardened.rtl88x2bu)
- linuxKernel.packages.linux_5_10.rtl88x2bu
- linuxPackages_5_10_hardened.rtl88x2bu (linuxKernel.packages.linux_5_10_hardened.rtl88x2bu)
- linuxKernel.packages.linux_5_15.rtl88x2bu
- linuxPackages_5_15_hardened.rtl88x2bu (linuxKernel.packages.linux_5_15_hardened.rtl88x2bu)
- linuxKernel.packages.linux_5_4.rtl88x2bu
- linuxPackages_5_4_hardened.rtl88x2bu (linuxKernel.packages.linux_5_4_hardened.rtl88x2bu)
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_6_1.rtl88x2bu)
- linuxPackages_hardened.rtl88x2bu (linuxPackages_6_1_hardened.rtl88x2bu)
- linuxKernel.packages.linux_6_5.rtl88x2bu
- linuxPackages_6_5_hardened.rtl88x2bu (linuxKernel.packages.linux_6_5_hardened.rtl88x2bu)
- linuxKernel.packages.linux_6_6.rtl88x2bu
- linuxPackages_6_6_hardened.rtl88x2bu (linuxKernel.packages.linux_6_6_hardened.rtl88x2bu)
- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_6_7.rtl88x2bu)
- linuxPackages_latest-libre.rtl88x2bu (linuxKernel.packages.linux_latest_libre.rtl88x2bu)
- linuxPackages-libre.rtl88x2bu (linuxKernel.packages.linux_libre.rtl88x2bu)
- linuxPackages_lqx.rtl88x2bu (linuxKernel.packages.linux_lqx.rtl88x2bu)
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod_latest.rtl88x2bu (linuxKernel.packages.linux_xanmod_latest.rtl88x2bu ,linuxPackages_xanmod_stable.rtl88x2bu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
