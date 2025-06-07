From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: 1.6 -> 1.7
Date: Sat, 07 Jun 2025 19:05:51 +0000
Message-ID: <414593.rc2134081638@nixpkgs.nixlore.dev>
In-Reply-To: <414593.patch.2c8348cc4abf@nixpkgs.nixlore.dev>
References: <414593@nixpkgs.nixlore.dev> <414593.patch.2c8348cc4abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414593#discussion_r2134081638
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
> @@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
>      "-Defi_sbat_distro_pkgname=${pname}"
>      "-Defi_sbat_distro_version=${version}"
>      "-Defi_sbat_distro_url=https://search.nixos.org/packages?channel=unstable&show=fwupd-efi&from=0&size=50&sort=relevance&query=fwupd-efi"
> +    "-Dgenpeimg=disabled"
>    ];
>  
>    meta = with lib; {

This might be a good opportunity to get rid of `with lib;`
