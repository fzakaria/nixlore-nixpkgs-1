From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi3: fix build failure due to wrong Kconfig
Date: Sat, 27 Jan 2024 05:47:14 +0000
Message-ID: <284035.c1913015123@nixpkgs.nixlore.dev>
In-Reply-To: <284035@nixpkgs.nixlore.dev>
References: <284035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284035#issuecomment-1913015123
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 284035` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- linuxKernel.kernels.linux_rpi3: plain log <https://termbin.com/64st>
- linuxKernel.kernels.linux_rpi3.dev: plain log <https://termbin.com/kbgc>

2 packages built:

- linuxKernel.kernels.linux_rpi4
- linuxKernel.kernels.linux_rpi4.dev
