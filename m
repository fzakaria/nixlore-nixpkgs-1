From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmfr: fix build failure for B7-rc1
Date: Sun, 21 Apr 2024 13:23:26 +0000
Message-ID: <305018.r2013398239@nixpkgs.nixlore.dev>
In-Reply-To: <305018@nixpkgs.nixlore.dev>
References: <305018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305018#pullrequestreview-2013398239
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 305018` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- linuxPackages.kvmfr (linuxKernel.packages.linux_6_6.kvmfr)
- linuxPackages_hardened.kvmfr (linuxPackages_6_6_hardened.kvmfr)
- linuxPackages_latest.kvmfr (linuxKernel.packages.linux_6_8.kvmfr)
- linuxPackages_latest-libre.kvmfr (linuxKernel.packages.linux_latest_libre.kvmfr)
- linuxPackages-libre.kvmfr (linuxKernel.packages.linux_libre.kvmfr)
- linuxPackages_lqx.kvmfr (linuxKernel.packages.linux_lqx.kvmfr)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod_latest.kvmfr (linuxKernel.packages.linux_xanmod_latest.kvmfr ,linuxPackages_xanmod_stable.kvmfr)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)

Reviewed-by: gmemstr <gmemstr@users.noreply.github.com>
