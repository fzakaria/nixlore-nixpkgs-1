From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix CVE-2025-5278
Date: Fri, 30 May 2025 09:04:22 +0000
Message-ID: <412276.rc2115463701@nixpkgs.nixlore.dev>
In-Reply-To: <412276.rc2115369790@nixpkgs.nixlore.dev>
References: <412276@nixpkgs.nixlore.dev> <412276.rc2115369790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412276#discussion_r2115463701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -124,6 +132,8 @@ stdenv.mkDerivation rec {
>      [
>        perl
>        xz.bin
> +      autoconf
> +      automake

Maybe just simplify it like this?  893c8092f912
