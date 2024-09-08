From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tests: don't include switch-to-configuration in DUT by default
Date: Sun, 08 Sep 2024 14:07:46 +0000
Message-ID: <340445.rc1749245735@nixpkgs.nixlore.dev>
In-Reply-To: <340445.rc1749200139@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev> <340445.rc1749200139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445#discussion_r1749245735
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -648,8 +652,13 @@ let
>            in [
>              (pkgs.grub2.override { inherit zfsSupport; })
>              (pkgs.grub2_efi.override { inherit zfsSupport; })
> +            pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader
> +            pkgs.perlPackages.FileCopyRecursive
> +            pkgs.perlPackages.XMLSAX
> +            pkgs.perlPackages.XMLSAXBase

They were pulled in by installer stc -> installer bootloader install script -> is grub by default lololololololofucking kill me
