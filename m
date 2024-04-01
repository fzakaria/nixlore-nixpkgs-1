From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sysdig: 0.35.3 -> 0.36.0
Date: Mon, 01 Apr 2024 07:26:34 +0000
Message-ID: <300630.c2029305678@nixpkgs.nixlore.dev>
In-Reply-To: <300630@nixpkgs.nixlore.dev>
References: <300630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300630#issuecomment-2029305678
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- linuxKernel.packages.linux_4_19_hardened.sysdig
- linuxKernel.packages.linux_5_4_hardened.sysdig
- linuxKernel.packages.linux_lqx.sysdig

  19 packages built:

- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxKernel.packages.linux_5_10_hardened.sysdig
- linuxKernel.packages.linux_5_15.sysdig
- linuxKernel.packages.linux_5_15_hardened.sysdig
- linuxKernel.packages.linux_5_4.sysdig
- linuxKernel.packages.linux_6_1.sysdig
- linuxKernel.packages.linux_6_1_hardened.sysdig
- linuxKernel.packages.linux_6_6.sysdig
- linuxKernel.packages.linux_hardened.sysdig (linuxKernel.packages.linux_6_6_hardened.sysdig)
- linuxKernel.packages.linux_6_7.sysdig
- linuxKernel.packages.linux_6_7_hardened.sysdig
- linuxKernel.packages.linux_6_8.sysdig
- linuxKernel.packages.linux_latest_libre.sysdig
- linuxKernel.packages.linux_libre.sysdig
- linuxKernel.packages.linux_xanmod.sysdig
- linuxKernel.packages.linux_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_stable.sysdig)
- linuxKernel.packages.linux_zen.sysdig
- sysdig
