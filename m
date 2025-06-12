From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp: 0.7.0 -> 0.7.1
Date: Thu, 12 Jun 2025 17:20:47 +0000
Message-ID: <415873.rc2143266199@nixpkgs.nixlore.dev>
In-Reply-To: <415873.patch.f67ffadda279@nixpkgs.nixlore.dev>
References: <415873@nixpkgs.nixlore.dev> <415873.patch.f67ffadda279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415873#discussion_r2143266199
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
> @@ -1,48 +1,32 @@
> [...]
>      repo = "amp";
> -    tag = version;
> -    hash = "sha256-xNadwz2agPbxvgUqrUf1+KsWTmeNh8hJIWcNwTzzM/M=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-YK+HSWTtSVLK8n7NDiif3bBqp/dQW2UTYo3yYcZ5cIA=";
>    };
>  
> -  cargoPatches = [ ./update_time_crate.patch ];

Oh, yes
