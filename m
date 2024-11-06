From: "rbozan" <rbozan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Wed, 06 Nov 2024 08:11:55 +0000
Message-ID: <353709.c2458957910@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2458957910
X-GitHub-Login: rbozan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a kernel bug, specifically with io_uring.
> 
> Edit: source: [lore.kernel.org/io-uring/2024110620-stretch-custodian-0e7d@gregkh/T#u](https://lore.kernel.org/io-uring/2024110620-stretch-custodian-0e7d@gregkh/T/#u)

I'm using this as a workaround for now:

```nix
boot.kernelPackages = pkgs.linuxPackages_latest;
```
