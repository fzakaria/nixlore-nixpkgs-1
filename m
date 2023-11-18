From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: add geospatial team to maintainers
Date: Sat, 18 Nov 2023 10:20:12 +0000
Message-ID: <267608.rc1398183703@nixpkgs.nixlore.dev>
In-Reply-To: <267608.rc1398158019@nixpkgs.nixlore.dev>
References: <267608@nixpkgs.nixlore.dev> <267608.rc1398158019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267608#discussion_r1398183703
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialindex/default.nix b/pkgs/development/libraries/libspatialindex/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Extensible spatial index library in C++";
>      homepage = "https://libspatialindex.org";
>      license = licenses.mit;
> +    maintainers = with maintainers; teams.geospatial.members;

Done. Thanks.
