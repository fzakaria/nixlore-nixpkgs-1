From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: 20.5 -> 21.0
Date: Sat, 13 Apr 2024 11:03:10 +0000
Message-ID: <303497.rc1563955388@nixpkgs.nixlore.dev>
In-Reply-To: <303497.patch.f54620d0891d@nixpkgs.nixlore.dev>
References: <303497@nixpkgs.nixlore.dev> <303497.patch.f54620d0891d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303497#discussion_r1563955388
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -120,13 +92,19 @@ in stdenv.mkDerivation {
> [...]
> +
>      buildInputs = [
>        gnutls libidn2 libtasn1 nasm p11-kit
>        libxml2 python3Packages.python
>        boost libmicrohttpd
>        gettext pcre-cpp yajl fribidi libva libdrm
> -      openssl gperf tinyxml2 taglib libssh
> +      openssl gperf tinyxml2 tinyxml-2 taglib libssh

Do we add both `tinyxml2` and `tinyxml-2` on purpose?

EDIT: I saw this duplication also a second time.
