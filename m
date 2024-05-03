From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: fix build of SOP libraries
Date: Fri, 03 May 2024 23:43:56 +0000
Message-ID: <308919.rc1589810335@nixpkgs.nixlore.dev>
In-Reply-To: <308919.patch.90e0533ffa68@nixpkgs.nixlore.dev>
References: <308919@nixpkgs.nixlore.dev> <308919.patch.90e0533ffa68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308919#discussion_r1589810335
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
> @@ -3788,9 +3787,6 @@ dont-distribute-packages:
>   - sqlcli-odbc
>   - sqlite-simple-interpolate
>   - sqlite-simple-typed
> - - squeal-postgresql
> - - squeal-postgresql-ltree
> - - squeal-postgresql-uuid-ossp

I don't know what these are but they all build now
