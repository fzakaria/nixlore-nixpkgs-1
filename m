From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giflib: fix mingw support
Date: Fri, 26 Apr 2024 12:56:42 +0000
Message-ID: <306811.rc1580999562@nixpkgs.nixlore.dev>
In-Reply-To: <306811.rc1580585540@nixpkgs.nixlore.dev>
References: <306811@nixpkgs.nixlore.dev> <306811.rc1580585540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306811#discussion_r1580999562
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/giflib/default.nix b/pkgs/development/libraries/giflib/default.nix
> @@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
>      # Build dll libraries.
>      (fetchurl {
> -      url = "https://aur.archlinux.org/cgit/aur.git/plain/001-mingw-build.patch?h=mingw-w64-giflib&id=4cf1e519bcf51338dc607d23388fca47d71790c0";
> -      sha256 = "KyJi3eqH/Ae+guEK6znraZI5+IPImaoYoW5NTkCvjsg=";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/001-mingw-build.patch?h=mingw-w64-giflib";

Thanks Sandro pointing out the missing pin.
I'm sorry about missing the pin.
Thanks wegank for the fix.
