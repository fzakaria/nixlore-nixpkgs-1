From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: drop ensurePermissions option
Date: Sun, 11 Feb 2024 21:13:48 +0000
Message-ID: <287602.rc1485665738@nixpkgs.nixlore.dev>
In-Reply-To: <287602.patch.d363f526259b@nixpkgs.nixlore.dev>
References: <287602@nixpkgs.nixlore.dev> <287602.patch.d363f526259b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287602#discussion_r1485665738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -161,33 +161,6 @@ in
>                '';
>              };
>  
> -            ensurePermissions = mkOption {

Shouldn't we have a mkRemovedOption?
