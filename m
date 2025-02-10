From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Mon, 10 Feb 2025 14:16:45 +0000
Message-ID: <380894.rc1949140083@nixpkgs.nixlore.dev>
In-Reply-To: <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1949140083
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -378,6 +400,16 @@ in
>          [here](https://caddyserver.com/docs/caddyfile/concepts#environment-variables)
>        '';
>      };
> +
> +    enforceConfigValidation = mkOption {

Nit: for consistency with Nginx, I'd name this option `validateConfigFile`.
