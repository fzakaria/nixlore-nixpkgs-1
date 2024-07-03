From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 03 Jul 2024 01:02:29 +0000
Message-ID: <324127.rc1663346120@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.f2ff5dc2678e@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.f2ff5dc2678e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663346120
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1848,7 +1848,7 @@ with pkgs;
>  
>    hyperpotamus = callPackage ../tools/misc/hyperpotamus { };
>  
> -  immich-cli = callPackage ../tools/misc/immich-cli { };
> +  immich-cli = immich.cli;

IMO we are better off removing this by moving it to `aliases.nix` and giving a `throw` there
