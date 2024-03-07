From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.35.1 -> 0.35.3
Date: Thu, 07 Mar 2024 08:40:22 +0000
Message-ID: <293688.r1921800368@nixpkgs.nixlore.dev>
In-Reply-To: <293688@nixpkgs.nixlore.dev>
References: <293688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293688#pullrequestreview-1921800368
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :v:

2 packages failed to build:
linuxPackages_4_19_hardened.sysdig linuxPackages_5_4_hardened.sysdig

19 packages built:
linuxKernel.packages.linux_4_19.sysdig linuxKernel.packages.linux_5_10.sysdig linuxPackages_5_10_hardened.sysdig linuxKernel.packages.linux_5_15.sysdig linuxPackages_5_15_hardened.sysdig linuxKernel.packages.linux_5_4.sysdig linuxKernel.packages.linux_6_1.sysdig linuxPackages_6_1_hardened.sysdig linuxPackages.sysdig linuxPackages_hardened.sysdig linuxPackages_latest.sysdig linuxPackages_6_7_hardened.sysdig linuxPackages_latest-libre.sysdig linuxPackages-libre.sysdig linuxPackages_lqx.sysdig linuxPackages_xanmod.sysdig linuxPackages_xanmod_latest.sysdig linuxPackages_zen.sysdig sysdig

Result of `nixpkgs-review pr 293688` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
- linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig)

  19 packages built:

- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxPackages_5_10_hardened.sysdig (linuxKernel.packages.linux_5_10_hardened.sysdig)
- linuxKernel.packages.linux_5_15.sysdig
- linuxPackages_5_15_hardened.sysdig (linuxKernel.packages.linux_5_15_hardened.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxKernel.packages.linux_6_1.sysdig
- linuxPackages_6_1_hardened.sysdig (linuxKernel.packages.linux_6_1_hardened.sysdig)
- linuxPackages.sysdig (linuxKernel.packages.linux_6_6.sysdig)
- linuxPackages_hardened.sysdig (linuxPackages_6_6_hardened.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_7.sysdig)
- linuxPackages_6_7_hardened.sysdig (linuxKernel.packages.linux_6_7_hardened.sysdig)
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig ,linuxPackages_xanmod_stable.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- sysdig

Should/Can we mark as broken for 4.19/5.4 hardend?

Reviewed-by: SebTM <SebTM@users.noreply.github.com>
