From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgbouncer: systemd support
Date: Thu, 15 Feb 2024 18:08:29 +0000
Message-ID: <285866.rc1491419916@nixpkgs.nixlore.dev>
In-Reply-To: <285866.patch.f6278d4f6a85@nixpkgs.nixlore.dev>
References: <285866@nixpkgs.nixlore.dev> <285866.patch.f6278d4f6a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285866#discussion_r1491419916
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -96,10 +93,9 @@ in {
>  
>      logFile = mkOption {
>        type = types.nullOr types.str;
> -      default = "pgbouncer.log";
> +      default = null;

This might be an unexpected change. Maybe add it to release 24.05 news?
