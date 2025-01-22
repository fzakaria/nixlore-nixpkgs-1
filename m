From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Wed, 22 Jan 2025 17:54:39 +0000
Message-ID: <367406.rc1925738999@nixpkgs.nixlore.dev>
In-Reply-To: <367406.rc1925613563@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev> <367406.rc1925613563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#discussion_r1925738999
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
> @@ -20,28 +19,25 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ukoethe";
>      repo = "vigra";
> -    rev = "093d57d15c8c237adf1704d96daa6393158ce299";
> -    sha256 = "sha256-pFANoT00Wkh1/Dyd2x75IVTfyaoVA7S86tafUSr29Og=";
> +    rev = "Version-1-12-1";
> +    sha256 = "sha256-ZmHj1BSyoMBCuxI5hrRiBEb5pDUsGzis+T5FSX27UN8=";

Again in #375389 . Sorry, it seems I did ping some people to review, even though this one is gonna be merged last. I should probably remove the commits that I have extracted in their own PR I guess.
