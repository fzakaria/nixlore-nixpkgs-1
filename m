From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openrazer: 3.7.0 -> 3.8.0
Date: Wed, 17 Apr 2024 10:22:18 +0000
Message-ID: <304648.c2060927881@nixpkgs.nixlore.dev>
In-Reply-To: <304648@nixpkgs.nixlore.dev>
References: <304648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304648#issuecomment-2060927881
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 304648` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxPackages_latest-libre.openrazer (linuxKernel.packages.linux_latest_libre.openrazer)
- linuxPackages-libre.openrazer (linuxKernel.packages.linux_libre.openrazer)

  23 packages built:

- linuxKernel.packages.linux_4_19.openrazer
- linuxPackages_4_19_hardened.openrazer (linuxKernel.packages.linux_4_19_hardened.openrazer)
- linuxKernel.packages.linux_5_10.openrazer
- linuxPackages_5_10_hardened.openrazer (linuxKernel.packages.linux_5_10_hardened.openrazer)
- linuxKernel.packages.linux_5_15.openrazer
- linuxPackages_5_15_hardened.openrazer (linuxKernel.packages.linux_5_15_hardened.openrazer)
- linuxKernel.packages.linux_5_4.openrazer
- linuxPackages_5_4_hardened.openrazer (linuxKernel.packages.linux_5_4_hardened.openrazer)
- linuxKernel.packages.linux_6_1.openrazer
- linuxPackages_6_1_hardened.openrazer (linuxKernel.packages.linux_6_1_hardened.openrazer)
- linuxPackages.openrazer (linuxKernel.packages.linux_6_6.openrazer)
- linuxPackages_hardened.openrazer (linuxPackages_6_6_hardened.openrazer)
- linuxPackages_latest.openrazer (linuxKernel.packages.linux_6_8.openrazer)
- linuxPackages_lqx.openrazer (linuxKernel.packages.linux_lqx.openrazer)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod_latest.openrazer (linuxKernel.packages.linux_xanmod_latest.openrazer ,linuxPackages_xanmod_stable.openrazer)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- openrazer-daemon (python311Packages.openrazer-daemon)
- openrazer-daemon.dist (python311Packages.openrazer-daemon.dist)
- openrazer-daemon.man (python311Packages.openrazer-daemon.man)
- polychromatic
- python311Packages.openrazer
- python311Packages.openrazer.dist
