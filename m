From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Wed, 30 Apr 2025 08:49:48 +0000
Message-ID: <401798.rc2068192316@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2067575348@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2067575348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2068192316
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

I agree with you. Do you want to rename to oidcClientSecretPath instead?
