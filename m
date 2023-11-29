From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: add man pages
Date: Wed, 29 Nov 2023 19:04:21 +0000
Message-ID: <270939.c1832527431@nixpkgs.nixlore.dev>
In-Reply-To: <270939@nixpkgs.nixlore.dev>
References: <270939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270939#issuecomment-1832527431
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  39 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.tbs
- linuxKernel.packages.linux_4_19_hardened.tbs
- linuxKernel.packages.linux_5_10.tbs
- linuxKernel.packages.linux_5_10_hardened.tbs
- linuxKernel.packages.linux_5_15.tbs
- linuxKernel.packages.linux_5_15_hardened.tbs
- linuxKernel.packages.linux_5_4.tbs
- linuxKernel.packages.linux_5_4_hardened.tbs
- linuxKernel.packages.linux_6_1.tbs
- linuxKernel.packages.linux_6_1_hardened.tbs
- linuxKernel.packages.linux_6_5.tbs
- linuxKernel.packages.linux_6_5_hardened.tbs
- linuxKernel.packages.linux_6_6.tbs
- linuxKernel.packages.linux_hardened.tbs
- linuxKernel.packages.linux_latest_libre.tbs
- linuxKernel.packages.linux_libre.tbs
- linuxKernel.packages.linux_lqx.tbs
- linuxKernel.packages.linux_testing_bcachefs.tbs
- linuxKernel.packages.linux_xanmod.tbs
- linuxKernel.packages.linux_xanmod_latest.tbs
- linuxKernel.packages.linux_xanmod_stable.tbs
- linuxKernel.packages.linux_zen.tbs
- linuxPackages-libre.tbs
- linuxPackages.tbs
- linuxPackages_4_19_hardened.tbs
- linuxPackages_5_10_hardened.tbs
- linuxPackages_5_15_hardened.tbs
- linuxPackages_5_4_hardened.tbs
- linuxPackages_6_1_hardened.tbs
- linuxPackages_6_5_hardened.tbs
- linuxPackages_hardened.tbs
- linuxPackages_latest-libre.tbs
- linuxPackages_latest.tbs
- linuxPackages_lqx.tbs
- linuxPackages_testing_bcachefs.tbs
- linuxPackages_xanmod.tbs
- linuxPackages_xanmod_latest.tbs
- linuxPackages_xanmod_stable.tbs
- linuxPackages_zen.tbs

  6 packages failed to build:

- patroni
- patroni.dist
- python310Packages.ydiff
- python310Packages.ydiff.dist
- ydiff (python311Packages.ydiff)
- ydiff.dist (python311Packages.ydiff.dist)

  8 packages built:

- patchutils
- patchutils.man
- patchutils_0_3_3
- patchutils_0_3_3.man
- patchutils_0_4_2
- patchutils_0_4_2.man
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
