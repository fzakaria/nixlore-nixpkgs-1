From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-pdfium: fix strictDeps build
Date: Fri, 17 Jan 2025 08:12:29 +0000
Message-ID: <374478.rc1919717878@nixpkgs.nixlore.dev>
In-Reply-To: <374478.rc1919707819@nixpkgs.nixlore.dev>
References: <374478@nixpkgs.nixlore.dev> <374478.rc1919707819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374478#discussion_r1919717878
X-GitHub-Login: wineee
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

According to the official [wiki](https://wiki.deepin.org/zh/03_%E6%8A%80%E6%9C%AF%E8%A7%84%E8%8C%83/01_%E6%96%87%E6%A1%A3%E8%A7%84%E8%8C%83/%E5%93%81%E7%89%8C%E4%B8%93%E6%9C%89%E5%90%8D%E8%AF%8D%E6%8C%87%E5%AF%BC%E6%96%B9%E9%92%88), we should always use lowercase "deepin"
