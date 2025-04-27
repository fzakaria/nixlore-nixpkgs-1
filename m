From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_movim:_0.30_=E2=86=92_0.30.1;_{movim,nixos.movi?= =?utf-8?q?m}:_mysql_=E2=86=92_mariadb?=
Date: Sun, 27 Apr 2025 21:51:28 +0000
Message-ID: <401596.rc2062729983@nixpkgs.nixlore.dev>
In-Reply-To: <401596.patch.9e32e76a7279@nixpkgs.nixlore.dev>
References: <401596@nixpkgs.nixlore.dev> <401596.patch.9e32e76a7279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401596#discussion_r2062729983
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -475,10 +475,10 @@ in
>        database = {
>          type = mkOption {
>            type = types.enum [
> -            "mysql"
> +            "mariadb"

Could add a deprecation warning if you you want for the old value.
