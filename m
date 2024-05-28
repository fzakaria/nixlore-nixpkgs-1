From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zathura: 0.5.5 -> 0.5.6; zathura-pdf-mupdf: 0.4.1 -> 0.4.2
Date: Tue, 28 May 2024 17:06:44 +0000
Message-ID: <314916.rc1617640725@nixpkgs.nixlore.dev>
In-Reply-To: <314916.rc1616935056@nixpkgs.nixlore.dev>
References: <314916@nixpkgs.nixlore.dev> <314916.rc1616935056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314916#discussion_r1617640725
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/pdf-poppler/default.nix b/pkgs/applications/misc/zathura/pdf-poppler/default.nix
> @@ -1,16 +1,34 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "zathura-pdf-poppler";
>    version = "0.3.2";
>  
>    src = fetchurl {
>      url = "https://pwmt.org/projects/${pname}/download/${pname}-${version}.tar.xz";
> -    sha256 = "049h8m9swxni7ar6fsbm0hb3fg4ffmjc3m6vyg78ilfi3kayxavi";
> +    hash = "sha256-049h8m9swxni7ar6fsbm0hb3fg4ffmjc3m6vyg78ilfi3kayxavi";

Fixed. Not sure why nixpkgs-review didn't pick that up.
