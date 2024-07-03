From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 03 Jul 2024 12:13:59 +0000
Message-ID: <324127.rc1664092643@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1663346120@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1663346120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1664092643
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

What I meant is, if it's a breaking change, users should know about it and be forced to replace `immich-cli` with `immich.cli`.
