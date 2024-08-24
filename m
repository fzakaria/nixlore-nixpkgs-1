From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix pg_config / postgresql headers moved to dev output
Date: Sat, 24 Aug 2024 11:45:37 +0000
Message-ID: <336994.rc1729946620@nixpkgs.nixlore.dev>
In-Reply-To: <336994.patch.050689db307b@nixpkgs.nixlore.dev>
References: <336994@nixpkgs.nixlore.dev> <336994.patch.050689db307b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336994#discussion_r1729946620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace Makefile \
> -      --replace /usr/local/pgsql ${postgresql} \
> +      --replace /usr/local/pgsql ${lib.getDev postgresql} \

Same here
