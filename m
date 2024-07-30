From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: 1.0-18-unstable-2023-09-05 -> 1.0-18-unstable-2024-04-25
Date: Tue, 30 Jul 2024 15:16:00 +0000
Message-ID: <330392.r2207995139@nixpkgs.nixlore.dev>
In-Reply-To: <330392@nixpkgs.nixlore.dev>
References: <330392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330392#pullrequestreview-2207995139
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

# ✅

Pretty simple diff.

Result of `nixpkgs-review pr 330392` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.gasket
- linuxKernel.packages.linux_4_19_hardened.gasket
- linuxKernel.packages.linux_5_10.gasket
- linuxKernel.packages.linux_5_10_hardened.gasket
- linuxKernel.packages.linux_5_4.gasket
- linuxKernel.packages.linux_5_4_hardened.gasket
- linuxPackages_4_19_hardened.gasket
- linuxPackages_5_10_hardened.gasket
- linuxPackages_5_4_hardened.gasket

  18 packages built:

- linuxKernel.packages.linux_5_15.gasket
- linuxPackages_5_15_hardened.gasket (linuxKernel.packages.linux_5_15_hardened.gasket)
- linuxKernel.packages.linux_6_1.gasket
- linuxPackages_latest.gasket (linuxKernel.packages.linux_6_10.gasket)
- linuxPackages_6_1_hardened.gasket (linuxKernel.packages.linux_6_1_hardened.gasket)
- linuxPackages.gasket (linuxKernel.packages.linux_6_6.gasket)
- linuxPackages_hardened.gasket (linuxPackages_6_6_hardened.gasket)
- linuxKernel.packages.linux_6_8.gasket
- linuxPackages_6_8_hardened.gasket (linuxKernel.packages.linux_6_8_hardened.gasket)
- linuxKernel.packages.linux_6_9.gasket
- linuxPackages_6_9_hardened.gasket (linuxKernel.packages.linux_6_9_hardened.gasket)
- linuxPackages_latest-libre.gasket (linuxKernel.packages.linux_latest_libre.gasket)
- linuxPackages-libre.gasket (linuxKernel.packages.linux_libre.gasket)
- linuxPackages_lqx.gasket (linuxKernel.packages.linux_lqx.gasket)
- linuxPackages_xanmod.gasket (linuxKernel.packages.linux_xanmod.gasket)
- linuxPackages_xanmod_latest.gasket (linuxKernel.packages.linux_xanmod_latest.gasket ,linuxPackages_xanmod_stable.gasket)
- linuxPackages_zen.gasket (linuxKernel.packages.linux_zen.gasket)
- nixpkgs-manual

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
