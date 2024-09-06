From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 17:00:58 +0000
Message-ID: <279011.rc1747450361@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1747359246@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1747359246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747450361
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,280 @@
> [...]
> +      '';
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      description = "The user (and PostgreSQL database name) used to run the gancio server";
> +      default = "gancio";
> +    };

I'm agreeing that it should be fixed, why so salty?
