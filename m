From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-pdfium: fix strictDeps build
Date: Fri, 17 Jan 2025 08:05:47 +0000
Message-ID: <374478.rc1919710100@nixpkgs.nixlore.dev>
In-Reply-To: <374478.rc1919707819@nixpkgs.nixlore.dev>
References: <374478@nixpkgs.nixlore.dev> <374478.rc1919707819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374478#discussion_r1919710100
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/deepin-pdfium/default.nix b/pkgs/desktops/deepin/library/deepin-pdfium/default.nix
> @@ -28,13 +31,16 @@ stdenv.mkDerivation rec {
> [...]
> +    libjpeg
>      lcms2
>      openjpeg
>    ];
>  
>    meta = with lib; {
> -    description = "development library for pdf on deepin";
> +    description = "Development library for PDF on Deepin";

Taken from https://github.com/linuxdeepin/deepin-pdfium.

I will correct it here.
