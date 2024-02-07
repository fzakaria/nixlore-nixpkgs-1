From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: 2.5.0 -> 3.0.0
Date: Wed, 07 Feb 2024 07:41:54 +0000
Message-ID: <286057.rc1481012913@nixpkgs.nixlore.dev>
In-Reply-To: <286057.patch.7920b15ab455@nixpkgs.nixlore.dev>
References: <286057@nixpkgs.nixlore.dev> <286057.patch.7920b15ab455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286057#discussion_r1481012913
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/precice/default.nix b/pkgs/development/libraries/precice/default.nix
> @@ -25,7 +29,7 @@ stdenv.mkDerivation rec {
>    );
>  
>    nativeBuildInputs = [ cmake gcc ];
> -  buildInputs = [ boost eigen libxml2 mpi python3 python3.pkgs.numpy ];
> +  buildInputs = [ boost eigen libxml2 mpi python3 python3.pkgs.numpy pkg-config petsc ];

`pkg-config` should be native and the Python thingies as well probably?
