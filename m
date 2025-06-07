From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: 1.6 -> 1.7
Date: Sat, 07 Jun 2025 22:29:50 +0000
Message-ID: <414593.rc2134186374@nixpkgs.nixlore.dev>
In-Reply-To: <414593.rc2134180324@nixpkgs.nixlore.dev>
References: <414593@nixpkgs.nixlore.dev> <414593.rc2134180324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414593#discussion_r2134186374
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
> @@ -10,13 +10,13 @@
>    python3Packages,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

GitHub does unfortunately not allow review suggestions for lines too far away from changes.
