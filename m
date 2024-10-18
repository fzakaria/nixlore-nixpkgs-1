From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/misc/docker-registry: fix extraConfig docs
Date: Fri, 18 Oct 2024 23:18:14 +0000
Message-ID: <349495.rc1807087611@nixpkgs.nixlore.dev>
In-Reply-To: <349495.patch.00e1112f9b7b@nixpkgs.nixlore.dev>
References: <349495@nixpkgs.nixlore.dev> <349495.patch.00e1112f9b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349495#discussion_r1807087611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -96,7 +96,12 @@ in {
> [...]
>      extraConfig = lib.mkOption {
>        description = ''
> -        Docker extra registry configuration via environment variables.
> +        Docker extra registry configuration.
> +      '';
> +      example = lib.literalExpression ''
> +        {
> +          log.level = "debug";

You are sure we don't need to quote the left side?
