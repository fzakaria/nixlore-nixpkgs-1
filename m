From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 03 Jul 2024 09:36:49 +0000
Message-ID: <324127.rc1663893967@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1663346120@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1663346120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663893967
X-GitHub-Login: Atemu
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

No throw IMHO, just an alias is fine. People who don't like aliases should disallow them in their config.
