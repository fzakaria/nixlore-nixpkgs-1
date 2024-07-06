From: "alienman5k" <alienman5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno: fix css issue with patch file
Date: Sat, 06 Jul 2024 14:48:59 +0000
Message-ID: <324697.rc1667377739@nixpkgs.nixlore.dev>
In-Reply-To: <324697.rc1666470866@nixpkgs.nixlore.dev>
References: <324697@nixpkgs.nixlore.dev> <324697.rc1666470866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324697#discussion_r1667377739
X-GitHub-Login: alienman5k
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

I'll make those changes tomorrow once I'm back.
