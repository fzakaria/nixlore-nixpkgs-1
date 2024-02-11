From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: 0.34.1 -> 0.35.1
Date: Sun, 11 Feb 2024 21:24:27 +0000
Message-ID: <288032.c1937874737@nixpkgs.nixlore.dev>
In-Reply-To: <288032@nixpkgs.nixlore.dev>
References: <288032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288032#issuecomment-1937874737
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288032` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
- linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig)

  21 packages built:

- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxPackages_5_10_hardened.sysdig (linuxKernel.packages.linux_5_10_hardened.sysdig)
- linuxKernel.packages.linux_5_15.sysdig
- linuxPackages_5_15_hardened.sysdig (linuxKernel.packages.linux_5_15_hardened.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxPackages.sysdig (linuxKernel.packages.linux_6_1.sysdig)
- linuxPackages_hardened.sysdig (linuxPackages_6_1_hardened.sysdig)
- linuxKernel.packages.linux_6_5.sysdig
- linuxPackages_6_5_hardened.sysdig (linuxKernel.packages.linux_6_5_hardened.sysdig)
- linuxKernel.packages.linux_6_6.sysdig
- linuxPackages_6_6_hardened.sysdig (linuxKernel.packages.linux_6_6_hardened.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_7.sysdig)
- linuxPackages_6_7_hardened.sysdig (linuxKernel.packages.linux_6_7_hardened.sysdig)
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig ,linuxPackages_xanmod_stable.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- sysdig
