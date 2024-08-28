From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users.mysql: remove `with lib;`
Date: Wed, 28 Aug 2024 23:29:15 +0000
Message-ID: <338043.rc1735390073@nixpkgs.nixlore.dev>
In-Reply-To: <338043.patch.15b6c50fa91a@nixpkgs.nixlore.dev>
References: <338043@nixpkgs.nixlore.dev> <338043.patch.15b6c50fa91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338043#discussion_r1735390073
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -121,91 +118,91 @@ in
> [...]
> +              type = lib.types.bool;
>                default = false;
>                description = ''
>                  By default, `pam_mysql` keeps the connection to the MySQL
>                  database until the session is closed. If this option is set to true it
>                  disconnects every time the PAM operation has finished. This option may
> -                be useful in case the session lasts quite long.
> +                be useful in case the session lib.lasts quite long.

revert
