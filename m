From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.14.1-unstable-2024-01-30 -> 1.14.4
Date: Tue, 16 Apr 2024 20:16:04 +0000
Message-ID: <299660.c2059853869@nixpkgs.nixlore.dev>
In-Reply-To: <299660@nixpkgs.nixlore.dev>
References: <299660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299660#issuecomment-2059853869
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299660` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxPackages_latest-libre.evdi (linuxKernel.packages.linux_latest_libre.evdi)
- linuxPackages-libre.evdi (linuxKernel.packages.linux_libre.evdi)

  17 packages built:

- linuxKernel.packages.linux_4_19.evdi
- linuxPackages_4_19_hardened.evdi (linuxKernel.packages.linux_4_19_hardened.evdi)
- linuxKernel.packages.linux_5_10.evdi
- linuxPackages_5_10_hardened.evdi (linuxKernel.packages.linux_5_10_hardened.evdi)
- linuxKernel.packages.linux_5_15.evdi
- linuxPackages_5_15_hardened.evdi (linuxKernel.packages.linux_5_15_hardened.evdi)
- linuxKernel.packages.linux_5_4.evdi
- linuxPackages_5_4_hardened.evdi (linuxKernel.packages.linux_5_4_hardened.evdi)
- linuxKernel.packages.linux_6_1.evdi
- linuxPackages_6_1_hardened.evdi (linuxKernel.packages.linux_6_1_hardened.evdi)
- linuxPackages.evdi (linuxKernel.packages.linux_6_6.evdi)
- linuxPackages_hardened.evdi (linuxPackages_6_6_hardened.evdi)
- linuxPackages_latest.evdi (linuxKernel.packages.linux_6_8.evdi)
- linuxPackages_lqx.evdi (linuxKernel.packages.linux_lqx.evdi)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_latest.evdi ,linuxPackages_xanmod_stable.evdi)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)

failures are expected: https://hydra.nixos.org/build/256420502 and https://hydra.nixos.org/build/256423699
