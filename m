From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portunus: add seedSettings option
Date: Thu, 18 Jan 2024 09:56:47 +0000
Message-ID: <279050.rc1457199318@nixpkgs.nixlore.dev>
In-Reply-To: <279050.patch.fd199bdc5b31@nixpkgs.nixlore.dev>
References: <279050@nixpkgs.nixlore.dev> <279050.patch.fd199bdc5b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279050#discussion_r1457199318
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -37,6 +37,15 @@ in
>        '';
>      };
>  
> +    seedSettings = lib.mkOption {
> +      type = with lib.types; nullOr (attrsOf (listOf (attrsOf anything)));
> +      default = null;
> +      description = lib.mdDoc ''
> +        Seed settings for users and grousp.

```suggestion
        Seed settings for users and groups.
```
