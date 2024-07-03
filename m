From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scion: improve robustness
Date: Wed, 03 Jul 2024 05:44:53 +0000
Message-ID: <324059.rc1663523151@nixpkgs.nixlore.dev>
In-Reply-To: <324059.patch.260e5f2b98c3@nixpkgs.nixlore.dev>
References: <324059@nixpkgs.nixlore.dev> <324059.patch.260e5f2b98c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324059#discussion_r1663523151
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
> @@ -35,6 +35,8 @@ buildGoModule {
>  
>    doCheck = true;
>  
> +  tags = [ "sqlite_mattn" ];

Interesting find, nice work!
