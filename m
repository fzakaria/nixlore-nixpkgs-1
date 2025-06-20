From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastchess: init at 1.4.0-alpha
Date: Fri, 20 Jun 2025 07:51:46 +0000
Message-ID: <418338.c2990169284@nixpkgs.nixlore.dev>
In-Reply-To: <418338@nixpkgs.nixlore.dev>
References: <418338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418338#issuecomment-2990169284
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```nix
> > postPatch = ''
> >     substituteInPlace app/Makefile \
> >       --replace "-march=native" "-march=x86-64"
> >   '';
> > ```
> 
> Hi,
> 
> Yes is ok but if you want to build on other arch is better to remove :
> 
> ```
> postPatch = ''
>     substituteInPlace app/Makefile \
>       --replace "-march=native" "-march=x86-64"
>   '';
> ```
> 
> Best Regards

I believe that fastchess supports ARM so I think I'm going to remove it.

Best Regards
