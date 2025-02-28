From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Fri, 28 Feb 2025 18:08:40 +0000
Message-ID: <365249.rc1975834436@nixpkgs.nixlore.dev>
In-Reply-To: <365249.rc1975758671@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev> <365249.rc1975758671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#discussion_r1975834436
X-GitHub-Login: felbinger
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

how? I tried to manipulate the default with buildEnv, but this didn't work
