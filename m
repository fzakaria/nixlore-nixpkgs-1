From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users.mysql: remove `with lib;`
Date: Wed, 28 Aug 2024 23:29:02 +0000
Message-ID: <338043.rc1735389984@nixpkgs.nixlore.dev>
In-Reply-To: <338043.patch.15b6c50fa91a@nixpkgs.nixlore.dev>
References: <338043@nixpkgs.nixlore.dev> <338043.patch.15b6c50fa91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338043#discussion_r1735389984
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -1,66 +1,63 @@
> [...]
>            options = {
> -            table = mkOption {
> -              type = types.str;
> +            table = lib.mkOption {
> +              type = lib.types.str;
>                example = "users";
> -              description = "The name of table that maps unique login names to the passwords.";
> +              description = "The name of table that maps lib.unique login names to the passwords.";

revert
