From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: clean up and refactor
Date: Mon, 18 Nov 2024 20:19:01 +0000
Message-ID: <357034.rc1847217297@nixpkgs.nixlore.dev>
In-Reply-To: <357034.rc1847143793@nixpkgs.nixlore.dev>
References: <357034@nixpkgs.nixlore.dev> <357034.rc1847143793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357034#discussion_r1847217297
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -73,24 +53,39 @@ let
> [...]
>    };
>  
> -  description = "Set of integrated tools for the R language";
>  in
> -(if server then stdenv.mkDerivation else mkDerivation)
> -  (rec {
> -    inherit pname version src RSTUDIO_VERSION_MAJOR RSTUDIO_VERSION_MINOR RSTUDIO_VERSION_PATCH RSTUDIO_VERSION_SUFFIX;
> +stdenv.mkDerivation rec {

Thanks for the suggestion. This is still WIP so I'll put it into draft.
