From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.30.06 -> 6.32.00
Date: Thu, 30 May 2024 23:52:37 +0000
Message-ID: <310309.rc1621528437@nixpkgs.nixlore.dev>
In-Reply-To: <310309.rc1621342261@nixpkgs.nixlore.dev>
References: <310309@nixpkgs.nixlore.dev> <310309.rc1621342261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310309#discussion_r1621528437
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -90,15 +88,14 @@ stdenv.mkDerivation rec {
> [...]
>      lz4
>      xz
>      gsl
>      gtest
>      openblas
>      openssl
>      xxHash
> -    libAfterImage

Good question! Root is now forcing to statically link against builtin lol afterimage because it contains custom patches. I was not with my laptop today so I have a hard time finding the commit that made this change, but I'll upgrade on this tomorrow
