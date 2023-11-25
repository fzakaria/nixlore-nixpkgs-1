From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud27: 27.1.3 -> 27.1.4; nextcloud26: 26.0.8 -> 26.0.9
Date: Sat, 25 Nov 2023 22:12:16 +0000
Message-ID: <269527.rc1405245322@nixpkgs.nixlore.dev>
In-Reply-To: <269527.patch.79e3ab84dd10@nixpkgs.nixlore.dev>
References: <269527@nixpkgs.nixlore.dev> <269527.patch.79e3ab84dd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269527#discussion_r1405245322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
> @@ -62,6 +65,7 @@ in {
>  
>        services.postgresql = {
>          enable = true;
> +        package = pkgs.postgresql_14;

Why is this needed?
