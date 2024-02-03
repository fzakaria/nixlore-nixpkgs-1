From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Sat, 03 Feb 2024 14:00:36 +0000
Message-ID: <277456.rc1477069274@nixpkgs.nixlore.dev>
In-Reply-To: <277456.rc1463299976@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.rc1463299976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1477069274
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -45,115 +79,112 @@ in
> [...]
>          };
>  
>          host = mkOption {
>            type = types.nullOr types.str;
>            default = {
>              PostgreSQL = "/run/postgresql";
> -            MySQL = "localhost";
>            }.${cfg.database.type};

Fixed. I have removed the `database.type` option completely.
