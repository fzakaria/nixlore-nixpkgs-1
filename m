From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Tue, 10 Sep 2024 08:45:05 +0000
Message-ID: <335482.c2340043372@nixpkgs.nixlore.dev>
In-Reply-To: <335482@nixpkgs.nixlore.dev>
References: <335482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335482#issuecomment-2340043372
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335482` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.framework-laptop-kmod
- linuxKernel.packages.linux_4_19_hardened.framework-laptop-kmod
- linuxKernel.packages.linux_5_10.framework-laptop-kmod
- linuxKernel.packages.linux_5_10_hardened.framework-laptop-kmod
- linuxKernel.packages.linux_5_15.framework-laptop-kmod
- linuxKernel.packages.linux_5_15_hardened.framework-laptop-kmod
- linuxKernel.packages.linux_5_4.framework-laptop-kmod
- linuxKernel.packages.linux_5_4_hardened.framework-laptop-kmod
- linuxPackages_4_19_hardened.framework-laptop-kmod
- linuxPackages_5_10_hardened.framework-laptop-kmod
- linuxPackages_5_15_hardened.framework-laptop-kmod
- linuxPackages_5_4_hardened.framework-laptop-kmod

  11 packages built:

- linuxKernel.packages.linux_6_1.framework-laptop-kmod
- linuxPackages_latest.framework-laptop-kmod (linuxKernel.packages.linux_6_10.framework-laptop-kmod)
- linuxPackages_6_1_hardened.framework-laptop-kmod (linuxKernel.packages.linux_6_1_hardened.framework-laptop-kmod)
- linuxPackages.framework-laptop-kmod (linuxKernel.packages.linux_6_6.framework-laptop-kmod)
- linuxPackages_hardened.framework-laptop-kmod (linuxPackages_6_6_hardened.framework-laptop-kmod)
- linuxPackages_latest-libre.framework-laptop-kmod (linuxKernel.packages.linux_latest_libre.framework-laptop-kmod)
- linuxPackages-libre.framework-laptop-kmod (linuxKernel.packages.linux_libre.framework-laptop-kmod)
- linuxPackages_lqx.framework-laptop-kmod (linuxKernel.packages.linux_lqx.framework-laptop-kmod)
- linuxPackages_xanmod.framework-laptop-kmod (linuxKernel.packages.linux_xanmod.framework-laptop-kmod)
- linuxPackages_xanmod_latest.framework-laptop-kmod (linuxKernel.packages.linux_xanmod_latest.framework-laptop-kmod ,linuxPackages_xanmod_stable.framework-laptop-kmod)
- linuxPackages_zen.framework-laptop-kmod (linuxKernel.packages.linux_zen.framework-laptop-kmod)
