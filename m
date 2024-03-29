From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cuelang: refactor
Date: Fri, 29 Mar 2024 01:50:51 +0000
Message-ID: <299764.rc1543943999@nixpkgs.nixlore.dev>
In-Reply-To: <299764.rc1543199688@nixpkgs.nixlore.dev>
References: <299764@nixpkgs.nixlore.dev> <299764.rc1543199688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299764#discussion_r1543943999
X-GitHub-Login: aaronjheng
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

`cue` has been renamed to `kew`. See https://github.com/ravachol/kew/commit/2334207e83f68d9fd781997be5db4c410ef4f865.
