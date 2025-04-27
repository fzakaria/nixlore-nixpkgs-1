From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_movim:_0.30_=E2=86=92_0.30.1;_{movim,nixos.movi?= =?utf-8?q?m}:_mysql_=E2=86=92_mariadb?=
Date: Sun, 27 Apr 2025 21:50:42 +0000
Message-ID: <401596.rc2062729811@nixpkgs.nixlore.dev>
In-Reply-To: <401596.patch.9e32e76a7279@nixpkgs.nixlore.dev>
References: <401596@nixpkgs.nixlore.dev> <401596.patch.9e32e76a7279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401596#discussion_r2062729811
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -621,7 +621,7 @@ in
>              DB_DRIVER =
>                {
>                  "postgresql" = "pgsql";
> -                "mysql" = "mysql";
> +                "mariadb" = "mysql";

I haven't looked at the actual code changes to drop mysql support, but I'm surprised the value of this configuration setting is still "mysql" rather than "mariadb".

I'm just gonna trust you that this works and isn't a deprecated value!
