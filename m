From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.21-unstable-2021-09-01 -> 0.22
Date: Sat, 28 Dec 2024 15:17:42 +0000
Message-ID: <368294.rc1898941073@nixpkgs.nixlore.dev>
In-Reply-To: <368294.patch.88b274611d59@nixpkgs.nixlore.dev>
References: <368294@nixpkgs.nixlore.dev> <368294.patch.88b274611d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368294#discussion_r1898941073
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -10,33 +10,23 @@
> [...]
> +  version = "0.22-unstable-2024-12-26";
>  
>    src = fetchFromGitHub {
>      owner = "freebsd";
>      repo = "atf";
> -    rev = "55c21b2c5fb189bbdfccb2b297bfa89236502542";
> -    hash = "sha256-u0YBPcoIBvqBVaytaO9feBaRnQygtzEPGJV0ItI1Vco=";
> +    rev = "f77b0c9a4bad26f19b11faea7a2641c01f6746c0";

rev = "${pname}-${version}";
