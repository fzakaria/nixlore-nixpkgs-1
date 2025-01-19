From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyp2mat: fix cross build
Date: Sun, 19 Jan 2025 11:29:02 +0000
Message-ID: <375019.rc1921531840@nixpkgs.nixlore.dev>
In-Reply-To: <375019.rc1921531342@nixpkgs.nixlore.dev>
References: <375019@nixpkgs.nixlore.dev> <375019.rc1921531342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375019#discussion_r1921531840
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyp2mat/package.nix b/pkgs/by-name/hy/hyp2mat/package.nix
> @@ -25,20 +26,27 @@ stdenv.mkDerivation rec {
> [...]
>    ];
> 
>    buildInputs = [
>      libharu
>      libpng
>      zlib
> -    bison
>      flex

Apparently not. Sometimes it is required to find the header.
