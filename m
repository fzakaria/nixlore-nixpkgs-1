From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sun, 23 Mar 2025 20:46:26 +0000
Message-ID: <355716.rc2009243154@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009243154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +                default = 3306;
> +                description = "Database port.";
> +              };
> +              user = lib.mkOption {
> +                type = lib.types.nullOr lib.types.str;
> +                default = null;
> +                example = "root";
> +                description = "Database user name.";

```suggestion
                description = "Database port";
              };
              user = lib.mkOption {
                type = lib.types.nullOr lib.types.str;
                default = null;
                example = "alist";
                description = "Database user name";
```
