From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urlwatch: init module
Date: Wed, 09 Jul 2025 01:54:31 +0000
Message-ID: <423275.rc2193796777@nixpkgs.nixlore.dev>
In-Reply-To: <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev> <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275#discussion_r2193796777
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
> @@ -0,0 +1,88 @@
> [...]
> +    package = lib.mkPackageOption pkgs "urlwatch" { };
> +
> +    configuration = lib.mkOption {
> +      description = ''
> +        See https://urlwatch.readthedocs.io/en/latest/configuration.html
> +      '';
> +      default = { };
> +      example = ''

```suggestion
      example = lib.literalExpression ''
```
