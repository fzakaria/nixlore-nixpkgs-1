From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ena: 2.8.9 -> 2.12.0
Date: Tue, 14 May 2024 19:41:18 +0000
Message-ID: <310680.c2111012369@nixpkgs.nixlore.dev>
In-Reply-To: <310680@nixpkgs.nixlore.dev>
References: <310680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310680#issuecomment-2111012369
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310680` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- linuxKernel.packages.linux_4_19.ena
- linuxPackages_4_19_hardened.ena (linuxKernel.packages.linux_4_19_hardened.ena)
- linuxKernel.packages.linux_5_10.ena
- linuxPackages_5_10_hardened.ena (linuxKernel.packages.linux_5_10_hardened.ena)
- linuxKernel.packages.linux_5_15.ena
- linuxPackages_5_15_hardened.ena (linuxKernel.packages.linux_5_15_hardened.ena)
- linuxKernel.packages.linux_5_4.ena
- linuxPackages_5_4_hardened.ena (linuxKernel.packages.linux_5_4_hardened.ena)
- linuxPackages_lqx.ena (linuxKernel.packages.linux_lqx.ena)

  11 packages built:

- linuxKernel.packages.linux_6_1.ena
- linuxPackages_6_1_hardened.ena (linuxKernel.packages.linux_6_1_hardened.ena)
- linuxPackages.ena (linuxKernel.packages.linux_6_6.ena)
- linuxPackages_hardened.ena (linuxPackages_6_6_hardened.ena)
- linuxKernel.packages.linux_6_8.ena
- linuxPackages_latest.ena (linuxKernel.packages.linux_6_9.ena)
- linuxPackages_latest-libre.ena (linuxKernel.packages.linux_latest_libre.ena)
- linuxPackages-libre.ena (linuxKernel.packages.linux_libre.ena)
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod_latest.ena (linuxKernel.packages.linux_xanmod_latest.ena ,linuxPackages_xanmod_stable.ena)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)
