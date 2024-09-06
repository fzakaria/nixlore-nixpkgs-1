From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_2: 2.2.5 -> 2.2.6
Date: Fri, 06 Sep 2024 08:07:50 +0000
Message-ID: <339696.c2333488682@nixpkgs.nixlore.dev>
In-Reply-To: <339696@nixpkgs.nixlore.dev>
References: <339696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339696#issuecomment-2333488682
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does anyone know how to lock the kernel version? zfs is slower for the latest kernel, plus mergers, etc., and cannot be updated for a long time.
> 
> Can you elaborate on slower ? For reference for others that pin to the latest zfs compatible kernel

https://github.com/NixOS/nixpkgs/issues/337617#issue-2488142638

在youtube有评测结果lqx内核为游戏提供最佳的性能 2.2.5-6.9.11是其zfs最新可用的内核
由于不会指定版本目前我使用boot.kernelPackages = pkgs.linuxKernel.packages.linux_xanmod

There are reviews on youtube with results of the lqx kernel providing the best performance for gaming 2.2.5-6.9.11 is the latest available kernel for its zfs
Since I can't specify the version I currently use boot.kernelPackages = pkgs.linuxKernel.packages.linux_xanmod
