From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mealie: add extraOptions to allow setting trusted proxies
Date: Wed, 28 May 2025 18:21:29 +0000
Message-ID: <408843.rc2112499652@nixpkgs.nixlore.dev>
In-Reply-To: <408843.rc2108314886@nixpkgs.nixlore.dev>
References: <408843@nixpkgs.nixlore.dev> <408843.rc2108314886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408843#discussion_r2112499652
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -39,6 +39,15 @@ in
>        };
>      };
>  
> +    extraOptions = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [ ];
> +      example = [ "--forwarded-allow-ips=10.44.0.11" ];

Done!
