From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Sat, 01 Mar 2025 16:52:44 +0000
Message-ID: <365249.rc1976453360@nixpkgs.nixlore.dev>
In-Reply-To: <365249.rc1975758671@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev> <365249.rc1975758671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#discussion_r1976453360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/part-db.nix b/nixos/modules/services/web-apps/part-db.nix
> @@ -0,0 +1,247 @@
> [...]
> +        };
> +      };
> +    };
> +  };
> +
> +  config =
> +    let
> +      phpEnv = cfg.phpPackage.buildEnv {

We could use apply like https://github.com/NixOS/nixpkgs/blob/c3bb7450f2be4c01acc9d1b3e2ff45b7a21cd584/nixos/modules/services/misc/paperless.nix#L209
