From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Fri, 21 Mar 2025 15:37:01 +0000
Message-ID: <391836.rc2007842349@nixpkgs.nixlore.dev>
In-Reply-To: <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2007842349
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -39,6 +47,8 @@ stdenv.mkDerivation rec {
>        "--enable-libkeymap"
>        "--disable-nls"
>      ]
> +    # Compression support is autodetected because gzip et al are in stdenv.

Nit: `et al` → [`et al.`](https://en.wikipedia.org/wiki/List_of_Latin_phrases_(E)#et_alii)
