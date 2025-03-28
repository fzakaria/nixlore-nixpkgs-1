From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.23.2 -> 0.23.3
Date: Fri, 28 Mar 2025 10:52:58 +0000
Message-ID: <393888.rc2018408370@nixpkgs.nixlore.dev>
In-Reply-To: <393888.patch.c8c18f2aa3f8@nixpkgs.nixlore.dev>
References: <393888@nixpkgs.nixlore.dev> <393888.patch.c8c18f2aa3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393888#discussion_r2018408370
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
> @@ -20,13 +20,13 @@ let
> [...]
> +  version = "0.23.3";
>  
>    src = fetchFromGitHub {
>      owner = "FreeTubeApp";
>      repo = "FreeTube";
> -    tag = "v${finalAttrs.version}-beta";
> -    hash = "sha256-P0ENx8PDWbqfiBEsWv11R3Q/FE+rAFhhk49VyQgXIz4=";
> +    rev = "8db3d283c523045bf6831375b98479e3e0916339";

Could you please change this back to `v${finalAttrs.version}-beta` now that it's tagged?
