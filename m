From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zathura: 0.5.5 -> 0.5.6; zathura-pdf-mupdf: 0.4.1 -> 0.4.2
Date: Tue, 28 May 2024 09:51:28 +0000
Message-ID: <314916.rc1616935056@nixpkgs.nixlore.dev>
In-Reply-To: <314916.patch.34082ca934f4@nixpkgs.nixlore.dev>
References: <314916@nixpkgs.nixlore.dev> <314916.patch.34082ca934f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314916#discussion_r1616935056
X-GitHub-Login: Ma27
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

This is not an SRI hash (and the reason why this doesn't evaluate).
