From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mjolnir: add configuration options for native encryption
Date: Mon, 09 Dec 2024 16:36:51 +0000
Message-ID: <358219.rc1876308954@nixpkgs.nixlore.dev>
In-Reply-To: <358219.patch.e3b7e79298be@nixpkgs.nixlore.dev>
References: <358219@nixpkgs.nixlore.dev> <358219.patch.e3b7e79298be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358219#discussion_r1876308954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -122,6 +134,28 @@ in
>        };
>      };
>  
> +    encryption = lib.mkOption {
> +      description = ''
> +        `encryption` options (enables native E2E Encryption support without using pantalaimon as proxy).

This is not really a sentence
