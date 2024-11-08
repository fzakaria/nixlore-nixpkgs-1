From: "fakecache" <fakecache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Fri, 08 Nov 2024 07:10:21 +0000
Message-ID: <353709.c2463925747@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2463925747
X-GitHub-Login: fakecache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 6.12.5
> 
> As far as I understand, the bug is not present in non-lts kernels, i.e. 6.11 or later.
> 
> It should hopefully be fixed in lts kernels 6.1.116 and 6.6.60.

thanks i added latestet kernel to my config and I have no issues ! 
`boot.kernelPackages = pkgs.linuxPackages_latest;`
