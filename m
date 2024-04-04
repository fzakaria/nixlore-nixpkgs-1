From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: unstable-2023-12-03 -> 0-unstable-2024-01-02
Date: Thu, 04 Apr 2024 19:07:30 +0000
Message-ID: <300781.c2038002311@nixpkgs.nixlore.dev>
In-Reply-To: <300781@nixpkgs.nixlore.dev>
References: <300781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300781#issuecomment-2038002311
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- linuxKernel.packages.linux_4_19.framework-laptop-kmod
- linuxPackages_4_19_hardened.framework-laptop-kmod (linuxKernel.packages.linux_4_19_hardened.framework-laptop-kmod)
- linuxPackages_5_4_hardened.framework-laptop-kmod (linuxKernel.packages.linux_5_4_hardened.framework-laptop-kmod)
- linuxPackages_lqx.framework-laptop-kmod (linuxKernel.packages.linux_lqx.framework-laptop-kmod)

  17 packages built:

- linuxKernel.packages.linux_5_10.framework-laptop-kmod
- linuxPackages_5_10_hardened.framework-laptop-kmod (linuxKernel.packages.linux_5_10_hardened.framework-laptop-kmod)
- linuxKernel.packages.linux_5_15.framework-laptop-kmod
- linuxPackages_5_15_hardened.framework-laptop-kmod (linuxKernel.packages.linux_5_15_hardened.framework-laptop-kmod)
- linuxKernel.packages.linux_5_4.framework-laptop-kmod
- linuxKernel.packages.linux_6_1.framework-laptop-kmod
- linuxPackages_6_1_hardened.framework-laptop-kmod (linuxKernel.packages.linux_6_1_hardened.framework-laptop-kmod)
- linuxPackages.framework-laptop-kmod (linuxKernel.packages.linux_6_6.framework-laptop-kmod)
- linuxPackages_hardened.framework-laptop-kmod (linuxPackages_6_6_hardened.framework-laptop-kmod)
- linuxKernel.packages.linux_6_7.framework-laptop-kmod
- linuxPackages_6_7_hardened.framework-laptop-kmod (linuxKernel.packages.linux_6_7_hardened.framework-laptop-kmod)
- linuxPackages_latest.framework-laptop-kmod (linuxKernel.packages.linux_6_8.framework-laptop-kmod)
- linuxPackages_latest-libre.framework-laptop-kmod (linuxKernel.packages.linux_latest_libre.framework-laptop-kmod)
- linuxPackages-libre.framework-laptop-kmod (linuxKernel.packages.linux_libre.framework-laptop-kmod)
- linuxPackages_xanmod.framework-laptop-kmod (linuxKernel.packages.linux_xanmod.framework-laptop-kmod)
- linuxPackages_xanmod_latest.framework-laptop-kmod (linuxKernel.packages.linux_xanmod_latest.framework-laptop-kmod ,linuxPackages_xanmod_stable.framework-laptop-kmod)
- linuxPackages_zen.framework-laptop-kmod (linuxKernel.packages.linux_zen.framework-laptop-kmod)
