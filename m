From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Sat, 11 May 2024 15:13:29 +0000
Message-ID: <310809.rc1597463176@nixpkgs.nixlore.dev>
In-Reply-To: <310809.rc1597446391@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev> <310809.rc1597446391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#discussion_r1597463176
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19221,7 +19221,25 @@ with pkgs;
>  
>    norminette = callPackage ../development/tools/norminette { };
>  
> -  nwjs = callPackage ../development/tools/nwjs { };
> +  nwjs = callPackage ../development/tools/nwjs {
> +    version = "0.85.0";

Also all-packages may not be the best place for this, perhaps nwjs can be reworked to allow overrideAttrs?
