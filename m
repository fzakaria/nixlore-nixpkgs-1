From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno: fix css issue with patch file
Date: Fri, 05 Jul 2024 07:58:34 +0000
Message-ID: <324697.rc1666470866@nixpkgs.nixlore.dev>
In-Reply-To: <324697.patch.ac48770c383e@nixpkgs.nixlore.dev>
References: <324697@nixpkgs.nixlore.dev> <324697.patch.ac48770c383e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324697#discussion_r1666470866
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -73,6 +73,10 @@ buildNpmPackage' rec {
>      })
>    ];
>  
> +  patches = [
> +    ./scroll-width-fix.patch
> +  ];

A comment pointing to a NixOS/bruno issue so other maintainers will know what this patch is for would be nice.
