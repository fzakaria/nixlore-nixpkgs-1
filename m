From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 09:19:56 +0000
Message-ID: <394041.rc2019759775@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019470649@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019470649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019759775
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +              :::
> +            '';
> +          };
> +
> +          server-port = lib.mkOption {
> +            type = with lib.types; nullOr port;
> +            default = null;
> +            example = "3000";

Hm, I have no idea. I will find out. In other places I use `lib.literalExpression`. Would `lib.literalExpression "3000"` give me an integer again?
