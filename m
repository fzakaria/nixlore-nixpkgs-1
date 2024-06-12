From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Wed, 12 Jun 2024 23:42:11 +0000
Message-ID: <317840.rc1637255882@nixpkgs.nixlore.dev>
In-Reply-To: <317840.patch.3fb0e045a5e6@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev> <317840.patch.3fb0e045a5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#discussion_r1637255882
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -134,59 +123,36 @@ let
> [...]
> -        };
> -      };
> -
> -      enableHTTPS = mkOption {
> -        description = "Enable HTTPS when connecting to the server.";
> -        type = types.bool;
> -        default = true;
> +        type = types.str;

Why not the `hostPortSubmodule`?
