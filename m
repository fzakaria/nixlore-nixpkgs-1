From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.26 -> 0.3.27
Date: Sat, 13 Apr 2024 11:29:14 +0000
Message-ID: <301733.rc1563967523@nixpkgs.nixlore.dev>
In-Reply-To: <301733.patch.14069907d9f4@nixpkgs.nixlore.dev>
References: <301733@nixpkgs.nixlore.dev> <301733.patch.14069907d9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301733#discussion_r1563967523
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -141,17 +141,25 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "openblas";
> -  version = "0.3.25";
> +  version = "0.3.26";

Um.. hold on do we have an off-by-one problem somewhere?
