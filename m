From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cuelang: refactor
Date: Thu, 28 Mar 2024 17:05:44 +0000
Message-ID: <299764.rc1543326477@nixpkgs.nixlore.dev>
In-Reply-To: <299764.rc1543199688@nixpkgs.nixlore.dev>
References: <299764@nixpkgs.nixlore.dev> <299764.rc1543199688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299764#discussion_r1543326477
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3678,9 +3678,8 @@ with pkgs;
>  
>    cudd = callPackage ../development/libraries/cudd { };
>  
> -  cue = callPackage ../development/tools/cue { };
> -
> -  writeCueValidator = callPackage ../development/tools/cue/validator.nix { };
> +  cue = cuelang;

I was trying to package Cue, a music player: https://github.com/ravachol/cue
Here is it: https://github.com/NixOS/nixpkgs/pull/249095

That being said, I think it can be useful to differentiate them even being rarely used.
