From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 20 Feb 2024 03:35:43 +0000
Message-ID: <289701.rc1495206186@nixpkgs.nixlore.dev>
In-Reply-To: <289701.patch.5533f8b7189e@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.patch.5533f8b7189e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1495206186
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29399,7 +29399,9 @@ with pkgs;
>  
>    lmodern = callPackage ../data/fonts/lmodern { };
>  
> -  logiops = callPackage ../misc/drivers/logiops { };
> +  logiops_0_2_3 = callPackage ../misc/drivers/logiops/0_2_3.nix { };
> +  logiops_0_3_3 = callPackage ../misc/drivers/logiops/0_3_3.nix { };
> +  logiops = logiops_0_3_3;

0.2.3 is more of an exception so `logiops = callPackage … 0_3_3.nix` is fine & encouraged here.
