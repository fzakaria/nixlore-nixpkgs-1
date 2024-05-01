From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: Add finalPackage attribute
Date: Wed, 01 May 2024 18:08:57 +0000
Message-ID: <308238.rc1586588377@nixpkgs.nixlore.dev>
In-Reply-To: <308238.patch.0ffb87a33f45@nixpkgs.nixlore.dev>
References: <308238@nixpkgs.nixlore.dev> <308238.patch.0ffb87a33f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308238#discussion_r1586588377
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -83,6 +69,27 @@ in
>          example = "postgresql_15";
>        };
>  
> +      finalPackage = mkOption {
> +        type = types.package;
> +        internal = true;

Given that it's for "external consumption", I don't think this should be internal.
