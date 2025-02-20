From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Thu, 20 Feb 2025 17:21:50 +0000
Message-ID: <372911.rc1964048868@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1964048868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gokapi.nix b/nixos/modules/services/networking/gokapi.nix
> @@ -0,0 +1,136 @@
> [...]
> +          GOKAPI_DATA_DIR = lib.mkOption {
> +            type = lib.types.str;
> +            default = "%S/gokapi/data";
> +            description = "Sets the directory for the data.";
> +          };
> +          GOKAPI_PORT = lib.mkOption {
> +            type = lib.types.str;
> +            default = "53842";

```suggestion
            type = lib.types.port;
            default = 53842;
```
