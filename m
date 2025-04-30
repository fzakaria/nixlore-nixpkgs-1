From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Wed, 30 Apr 2025 09:08:29 +0000
Message-ID: <401798.rc2068223856@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2067575348@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2067575348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2068223856
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,576 @@
> [...]
> +      clientSecretPath = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = ''
> +          Path to the client secret of the client of OIDC.
> +        '';
> +      };
> +    };

Nevermind, I applied a patch to support `_FILE` env vars, so it's irrelevant to keep it.
