From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sat, 25 May 2024 17:53:21 +0000
Message-ID: <309156.rc1614791063@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1614791063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,307 @@
> [...]
> +              db_file = lib.mkOption {
> +                type = lib.types.str;
> +                default = "/var/lib/alist/data/data.db";
> +                description = "Database location, used by sqlite3";
> +              };
> +              table_prefix = lib.mkOption {
> +                type = lib.types.str;
> +                default = "x_";

```suggestion
                default = "alist_";
```
