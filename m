From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 23.07 -> 23.11
Date: Thu, 21 Mar 2024 18:14:38 +0000
Message-ID: <297787.c2013215345@nixpkgs.nixlore.dev>
In-Reply-To: <297787@nixpkgs.nixlore.dev>
References: <297787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297787#issuecomment-2013215345
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
>  3 packages failed to build:
>
>
- linuxKernel.packages.linux_4_19_hardened.dpdk-kmods
>
- linuxKernel.packages.linux_5_4_hardened.dpdk-kmods
>
- linuxKernel.packages.linux_lqx.dpdk-kmods
>
>

These appear to be unrelated to this change and do not build on `master` either.
