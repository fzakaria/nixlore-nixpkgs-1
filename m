From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852au: unstable-2024-04-16 -> unstable-2024-05-06
Date: Fri, 19 Jul 2024 15:45:52 +0000
Message-ID: <325905.c2239490451@nixpkgs.nixlore.dev>
In-Reply-To: <325905@nixpkgs.nixlore.dev>
References: <325905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325905#issuecomment-2239490451
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325905` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- linuxKernel.packages.linux_4_19.rtl8852au
- linuxPackages_4_19_hardened.rtl8852au (linuxKernel.packages.linux_4_19_hardened.rtl8852au)
- linuxPackages_5_10_hardened.rtl8852au (linuxKernel.packages.linux_5_10_hardened.rtl8852au)
- linuxPackages_5_15_hardened.rtl8852au (linuxKernel.packages.linux_5_15_hardened.rtl8852au)
- linuxPackages_5_4_hardened.rtl8852au (linuxKernel.packages.linux_5_4_hardened.rtl8852au)
- linuxPackages_6_1_hardened.rtl8852au (linuxKernel.packages.linux_6_1_hardened.rtl8852au)
- linuxPackages_hardened.rtl8852au (linuxPackages_6_6_hardened.rtl8852au)
- linuxPackages_6_8_hardened.rtl8852au (linuxKernel.packages.linux_6_8_hardened.rtl8852au)
- linuxPackages_6_9_hardened.rtl8852au (linuxKernel.packages.linux_6_9_hardened.rtl8852au)

  14 packages built:

- linuxKernel.packages.linux_5_10.rtl8852au
- linuxKernel.packages.linux_5_15.rtl8852au
- linuxKernel.packages.linux_5_4.rtl8852au
- linuxKernel.packages.linux_6_1.rtl8852au
- linuxPackages.rtl8852au (linuxKernel.packages.linux_6_6.rtl8852au)
- linuxKernel.packages.linux_6_8.rtl8852au
- linuxKernel.packages.linux_6_9.rtl8852au
- linuxPackages_latest-libre.rtl8852au (linuxKernel.packages.linux_latest_libre.rtl8852au)
- linuxPackages-libre.rtl8852au (linuxKernel.packages.linux_libre.rtl8852au)
- linuxPackages_lqx.rtl8852au (linuxKernel.packages.linux_lqx.rtl8852au)
- linuxPackages_xanmod.rtl8852au (linuxKernel.packages.linux_xanmod.rtl8852au)
- linuxPackages_xanmod_latest.rtl8852au (linuxKernel.packages.linux_xanmod_latest.rtl8852au ,linuxPackages_xanmod_stable.rtl8852au)
- linuxPackages_zen.rtl8852au (linuxKernel.packages.linux_zen.rtl8852au)
- linuxPackages_latest.rtl8852au
