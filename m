From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: resurrect cross compilation patch
Date: Tue, 26 Nov 2024 13:38:01 +0000
Message-ID: <357988.c2500827380@nixpkgs.nixlore.dev>
In-Reply-To: <357988@nixpkgs.nixlore.dev>
References: <357988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357988#issuecomment-2500827380
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Cross build fails with:
> > ```
> > error: output '/nix/store/1dvanx1bjrxqsvdvrhhrhzh03a958mkn-samba-riscv64-unknown-linux-gnu-4.20.4' is not allowed to refer to the following paths:
> >          /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > Investigating.
> 
> I can reproduce this issue.

This should have been fixed with https://github.com/NixOS/nixpkgs/pull/357988/commits/d04595402d1ecf7974feaddd206ae9d1bcaabdfc ?
