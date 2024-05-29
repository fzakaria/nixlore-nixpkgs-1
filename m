From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] linuxPackages.lttng-modules: 2.13.10 -> 2.13.13
Date: Wed, 29 May 2024 18:44:05 +0000
Message-ID: <315404.c2138047129@nixpkgs.nixlore.dev>
In-Reply-To: <315404@nixpkgs.nixlore.dev>
References: <315404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315404#issuecomment-2138047129
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #309482

Result of `nixpkgs-review pr 315404` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.lttng-modules
- linuxKernel.packages.linux_5_10_hardened.lttng-modules
- linuxKernel.packages.linux_5_4.lttng-modules
- linuxKernel.packages.linux_5_4_hardened.lttng-modules
- linuxPackages_5_10_hardened.lttng-modules
- linuxPackages_5_4_hardened.lttng-modules

  1 package failed to build:

- linuxPackages_lqx.lttng-modules (linuxKernel.packages.linux_lqx.lttng-modules)

  17 packages built:

- linuxKernel.packages.linux_4_19.lttng-modules
- linuxPackages_4_19_hardened.lttng-modules (linuxKernel.packages.linux_4_19_hardened.lttng-modules)
- linuxKernel.packages.linux_5_15.lttng-modules
- linuxPackages_5_15_hardened.lttng-modules (linuxKernel.packages.linux_5_15_hardened.lttng-modules)
- linuxKernel.packages.linux_6_1.lttng-modules
- linuxPackages_6_1_hardened.lttng-modules (linuxKernel.packages.linux_6_1_hardened.lttng-modules)
- linuxPackages.lttng-modules (linuxKernel.packages.linux_6_6.lttng-modules)
- linuxPackages_hardened.lttng-modules (linuxPackages_6_6_hardened.lttng-modules)
- linuxKernel.packages.linux_6_8.lttng-modules
- linuxPackages_6_8_hardened.lttng-modules (linuxKernel.packages.linux_6_8_hardened.lttng-modules)
- linuxPackages_latest.lttng-modules (linuxKernel.packages.linux_6_9.lttng-modules)
- linuxPackages_6_9_hardened.lttng-modules (linuxKernel.packages.linux_6_9_hardened.lttng-modules)
- linuxPackages_latest-libre.lttng-modules (linuxKernel.packages.linux_latest_libre.lttng-modules)
- linuxPackages-libre.lttng-modules (linuxKernel.packages.linux_libre.lttng-modules)
- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_latest.lttng-modules ,linuxPackages_xanmod_stable.lttng-modules)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)

In the previous PR, the `linux_lqx` version had a failure as well.
