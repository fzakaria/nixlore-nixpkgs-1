From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Move away from wiki.gnome.org (part 1)
Date: Tue, 30 Apr 2024 15:55:15 +0000
Message-ID: <308019.rc1585100807@nixpkgs.nixlore.dev>
In-Reply-To: <308019.patch.215fa1e09aad@nixpkgs.nixlore.dev>
References: <308019@nixpkgs.nixlore.dev> <308019.patch.215fa1e09aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308019#discussion_r1585100807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lasem/default.nix b/pkgs/development/libraries/lasem/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>      description = "SVG and MathML rendering library";
>      mainProgram = "lasem-render-0.4";
>  
> -    homepage = "https://wiki.gnome.org/Projects/Lasem";
> +    homepage = "https://gitlab.gnome.org/Archive/lasem";

The upstream moved to https://github.com/LasemProject/lasem
