From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Sun, 07 Jan 2024 08:17:46 +0000
Message-ID: <274418.rc1443958367@nixpkgs.nixlore.dev>
In-Reply-To: <274418.rc1441068595@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev> <274418.rc1441068595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#discussion_r1443958367
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -31,15 +31,13 @@ in
> [...]
>          description = mdDoc ''
>            Frp configuration, for configuration options
> -          see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_legacy_full.ini)
> -          or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_legacy_full.ini) on github.
> +          see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_full_example.toml)
> +          or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_full_example.toml) on github.
>          '';
>          example = literalExpression ''

oh! got it
