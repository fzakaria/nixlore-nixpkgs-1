From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Fri, 26 Jul 2024 18:47:36 +0000
Message-ID: <330049.r2202543756@nixpkgs.nixlore.dev>
In-Reply-To: <330049@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#pullrequestreview-2202543756
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 330049` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  23 packages built:

- linuxKernel.packages.linux_4_19.corefreq
- linuxPackages_4_19_hardened.corefreq (linuxKernel.packages.linux_4_19_hardened.corefreq)
- linuxKernel.packages.linux_5_10.corefreq
- linuxPackages_5_10_hardened.corefreq (linuxKernel.packages.linux_5_10_hardened.corefreq)
- linuxKernel.packages.linux_5_15.corefreq
- linuxPackages_5_15_hardened.corefreq (linuxKernel.packages.linux_5_15_hardened.corefreq)
- linuxKernel.packages.linux_5_4.corefreq
- linuxPackages_5_4_hardened.corefreq (linuxKernel.packages.linux_5_4_hardened.corefreq)
- linuxKernel.packages.linux_6_1.corefreq
- linuxPackages_latest.corefreq (linuxKernel.packages.linux_6_10.corefreq)
- linuxPackages_6_1_hardened.corefreq (linuxKernel.packages.linux_6_1_hardened.corefreq)
- linuxPackages.corefreq (linuxKernel.packages.linux_6_6.corefreq)
- linuxPackages_hardened.corefreq (linuxPackages_6_6_hardened.corefreq)
- linuxKernel.packages.linux_6_8.corefreq
- linuxPackages_6_8_hardened.corefreq (linuxKernel.packages.linux_6_8_hardened.corefreq)
- linuxKernel.packages.linux_6_9.corefreq
- linuxPackages_6_9_hardened.corefreq (linuxKernel.packages.linux_6_9_hardened.corefreq)
- linuxPackages_latest-libre.corefreq (linuxKernel.packages.linux_latest_libre.corefreq)
- linuxPackages-libre.corefreq (linuxKernel.packages.linux_libre.corefreq)
- linuxPackages_lqx.corefreq (linuxKernel.packages.linux_lqx.corefreq)
- linuxPackages_xanmod.corefreq (linuxKernel.packages.linux_xanmod.corefreq)
- linuxPackages_xanmod_latest.corefreq (linuxKernel.packages.linux_xanmod_latest.corefreq ,linuxPackages_xanmod_stable.corefreq)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)

Reviewed-by: AndersonTorres <AndersonTorres@users.noreply.github.com>
