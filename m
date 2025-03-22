From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chafa: support avif, jxl and svg image formats; add zsh completion; split outputs
Date: Sat, 22 Mar 2025 21:47:08 +0000
Message-ID: <369630.rc2008952165@nixpkgs.nixlore.dev>
In-Reply-To: <369630.patch.d4cfe92add42@nixpkgs.nixlore.dev>
References: <369630@nixpkgs.nixlore.dev> <369630.patch.d4cfe92add42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369630#discussion_r2008952165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
> @@ -27,22 +30,30 @@ stdenv.mkDerivation rec {
> [...]
>      libtool
>      pkg-config
>      which
> +    libavif
> +    libjxl
> +    librsvg
>      libxslt
>      libxml2

Are you sure the libs should be in natibeBuildInputs? Normally they go to buildInputs
