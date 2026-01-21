From: "cardboardcpu" <cardboardcpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/socketActivation: init
Date: Wed, 21 Jan 2026 21:06:41 +0000
Message-ID: <264900.rc2714340733@nixpkgs.nixlore.dev>
In-Reply-To: <264900.patch.e812d9550b0f@nixpkgs.nixlore.dev>
References: <264900@nixpkgs.nixlore.dev> <264900.patch.e812d9550b0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264900#discussion_r2714340733
X-GitHub-Login: cardboardcpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/socket-activation.nix b/nixos/modules/misc/socket-activation.nix
> @@ -0,0 +1,188 @@
> [...]
> +            Whether to create an http upstream entry for {var}`newSocketAddress` in nginx.
> +
> +            See <https://nginx.org/en/docs/http/ngx_http_upstream_module.html#upstream>
> +          '';
> +        };
> +
> +        extraSocketConfig = mkOption {
> +          type = types.attrs; # TODO: not exactly sure how to type this,

Maybe we could check our  [current systemd modules](https://github.com/NixOS/nixpkgs/blob/80e4adbcf8992d3fd27ad4964fbb84907f9478b0/nixos/lib/systemd-unit-options.nix#L261C1-L272C9) for how to handle those options.
