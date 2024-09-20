From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: fix kernel 6.11 compatibility
Date: Fri, 20 Sep 2024 00:49:04 +0000
Message-ID: <342528.c2362497137@nixpkgs.nixlore.dev>
In-Reply-To: <342528@nixpkgs.nixlore.dev>
References: <342528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342528#issuecomment-2362497137
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342528` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- linuxKernel.packages.linux_5_10.xone
- linuxKernel.packages.linux_5_10_hardened.xone
- linuxKernel.packages.linux_5_4.xone
- linuxKernel.packages.linux_5_4_hardened.xone

  14 packages built:

- linuxKernel.packages.linux_5_15.xone
- linuxKernel.packages.linux_5_15_hardened.xone
- linuxKernel.packages.linux_6_1.xone
- linuxKernel.packages.linux_6_10.xone
- linuxKernel.packages.linux_6_11.xone
- linuxKernel.packages.linux_6_1_hardened.xone
- linuxKernel.packages.linux_6_6.xone
- linuxKernel.packages.linux_hardened.xone (linuxKernel.packages.linux_6_6_hardened.xone)
- linuxKernel.packages.linux_latest_libre.xone
- linuxKernel.packages.linux_libre.xone
- linuxKernel.packages.linux_lqx.xone
- linuxKernel.packages.linux_xanmod.xone
- linuxKernel.packages.linux_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_stable.xone)
- linuxKernel.packages.linux_zen.xone
