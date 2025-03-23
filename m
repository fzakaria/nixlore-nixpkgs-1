From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chafa: support avif, jxl and svg image formats; add zsh completion; split outputs
Date: Sun, 23 Mar 2025 04:09:42 +0000
Message-ID: <369630.rc2009006437@nixpkgs.nixlore.dev>
In-Reply-To: <369630.rc2008952165@nixpkgs.nixlore.dev>
References: <369630@nixpkgs.nixlore.dev> <369630.rc2008952165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369630#discussion_r2009006437
X-GitHub-Login: folliehiyuki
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

Moved to `buildInputs` as suggested.
