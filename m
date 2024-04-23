From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852bu: init at f6aaa3c
Date: Tue, 23 Apr 2024 18:51:14 +0000
Message-ID: <306247.c2073191435@nixpkgs.nixlore.dev>
In-Reply-To: <306247@nixpkgs.nixlore.dev>
References: <306247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306247#issuecomment-2073191435
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 306247` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxPackages_4_19_hardened.rtl8852bu (linuxKernel.packages.linux_4_19_hardened.rtl8852bu)
- linuxPackages_5_10_hardened.rtl8852bu (linuxKernel.packages.linux_5_10_hardened.rtl8852bu)
- linuxPackages_5_15_hardened.rtl8852bu (linuxKernel.packages.linux_5_15_hardened.rtl8852bu)
- linuxPackages_5_4_hardened.rtl8852bu (linuxKernel.packages.linux_5_4_hardened.rtl8852bu)
- linuxPackages_6_1_hardened.rtl8852bu (linuxKernel.packages.linux_6_1_hardened.rtl8852bu)
- linuxPackages_hardened.rtl8852bu (linuxPackages_6_6_hardened.rtl8852bu)

  13 packages built:

- linuxKernel.packages.linux_4_19.rtl8852bu
- linuxKernel.packages.linux_5_10.rtl8852bu
- linuxKernel.packages.linux_5_15.rtl8852bu
- linuxKernel.packages.linux_5_4.rtl8852bu
- linuxKernel.packages.linux_6_1.rtl8852bu
- linuxPackages.rtl8852bu (linuxKernel.packages.linux_6_6.rtl8852bu)
- linuxPackages_latest.rtl8852bu (linuxKernel.packages.linux_6_8.rtl8852bu)
- linuxPackages_latest-libre.rtl8852bu (linuxKernel.packages.linux_latest_libre.rtl8852bu)
- linuxPackages-libre.rtl8852bu (linuxKernel.packages.linux_libre.rtl8852bu)
- linuxPackages_lqx.rtl8852bu (linuxKernel.packages.linux_lqx.rtl8852bu)
- linuxPackages_xanmod.rtl8852bu (linuxKernel.packages.linux_xanmod.rtl8852bu)
- linuxPackages_xanmod_latest.rtl8852bu (linuxKernel.packages.linux_xanmod_latest.rtl8852bu ,linuxPackages_xanmod_stable.rtl8852bu)
- linuxPackages_zen.rtl8852bu (linuxKernel.packages.linux_zen.rtl8852bu)
