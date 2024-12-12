From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add index option in virtual hosts
Date: Thu, 12 Dec 2024 09:28:59 +0000
Message-ID: <276863.rc1881702946@nixpkgs.nixlore.dev>
In-Reply-To: <276863.patch.a70364c0fe3a@nixpkgs.nixlore.dev>
References: <276863@nixpkgs.nixlore.dev> <276863.patch.a70364c0fe3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276863#discussion_r1881702946
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -286,6 +286,15 @@ with lib;
> [...]
>  
> +    index = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      example = "index.php index.html";
> +      description = lib.mdDoc ''
> +        Adds index directive.
> +      '';

```suggestion
      description = ''
        Adds index directive.
      '';
```
