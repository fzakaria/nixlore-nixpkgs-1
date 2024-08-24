From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: 0.17.2 -> 0.24.18
Date: Sat, 24 Aug 2024 15:12:31 +0000
Message-ID: <336887.rc1730016713@nixpkgs.nixlore.dev>
In-Reply-To: <336887.rc1729995703@nixpkgs.nixlore.dev>
References: <336887@nixpkgs.nixlore.dev> <336887.rc1729995703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336887#discussion_r1730016713
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/sqld/default.nix b/pkgs/servers/sql/sqld/default.nix
> @@ -1,35 +1,45 @@
> [...]
> +  cargoBuildFlags = [
> +    "--bin"
> +    "sqld"
> +  ];
> +
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = "${src}/Cargo.lock";

Oh, it was a search for `lang:nix lockfile`, so it wasn't from nixpkgs; my mistake.

Rebasing and fixing now.
