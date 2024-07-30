From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.ena: 2.12.0 -> 2.12.3; general maintenance
Date: Tue, 30 Jul 2024 09:47:00 +0000
Message-ID: <313941.c2257937290@nixpkgs.nixlore.dev>
In-Reply-To: <313941@nixpkgs.nixlore.dev>
References: <313941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313941#issuecomment-2257937290
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it builds now on all kernels!

Result of `nixpkgs-review pr 313941` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxKernel.packages.linux_lqx.ena
- linuxKernel.packages.linux_xanmod.ena
- linuxKernel.packages.linux_xanmod_latest.ena
- linuxKernel.packages.linux_xanmod_stable.ena
- linuxKernel.packages.linux_zen.ena

  19 packages built:

- linuxKernel.packages.linux_4_19.ena
- linuxKernel.packages.linux_4_19_hardened.ena
- linuxKernel.packages.linux_5_10.ena
- linuxKernel.packages.linux_5_10_hardened.ena
- linuxKernel.packages.linux_5_15.ena
- linuxKernel.packages.linux_5_15_hardened.ena
- linuxKernel.packages.linux_5_4.ena
- linuxKernel.packages.linux_5_4_hardened.ena
- linuxKernel.packages.linux_6_1.ena
- linuxKernel.packages.linux_6_10.ena
- linuxKernel.packages.linux_6_1_hardened.ena
- linuxKernel.packages.linux_6_6.ena
- linuxKernel.packages.linux_hardened.ena (linuxKernel.packages.linux_6_6_hardened.ena)
- linuxKernel.packages.linux_6_8.ena
- linuxKernel.packages.linux_6_8_hardened.ena
- linuxKernel.packages.linux_6_9.ena
- linuxKernel.packages.linux_6_9_hardened.ena
- linuxKernel.packages.linux_latest_libre.ena
- linuxKernel.packages.linux_libre.ena
