From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix version in changelog
Date: Sun, 21 Apr 2024 17:26:29 +0000
Message-ID: <305642.rc1573862248@nixpkgs.nixlore.dev>
In-Reply-To: <305642.patch.58b5b2748f6b@nixpkgs.nixlore.dev>
References: <305642@nixpkgs.nixlore.dev> <305642.patch.58b5b2748f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305642#discussion_r1573862248
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pgf-tikz/pgf-2.x.nix b/pkgs/tools/typesetting/tex/pgf-tikz/pgf-2.x.nix
> @@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    meta = with lib; {
>      homepage = "https://github.com/pgf-tikz/pgf";
> -    description = "A Portable Graphic Format for TeX - version ${version}";
> +    description = "A Portable Graphic Format for TeX - version ${finalAttrs.version}";

No version in description?
