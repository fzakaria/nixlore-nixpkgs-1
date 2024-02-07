From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Wed, 07 Feb 2024 17:01:50 +0000
Message-ID: <267454.rc1481807988@nixpkgs.nixlore.dev>
In-Reply-To: <267454.rc1446621997@nixpkgs.nixlore.dev>
References: <267454@nixpkgs.nixlore.dev> <267454.rc1446621997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267454#discussion_r1481807988
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix b/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "elm-i18next-gen";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "yonigibbs";
> +    repo = pname;

Why does this need to be changed?
