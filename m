From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.30.06 -> 6.32.00
Date: Sat, 01 Jun 2024 13:29:22 +0000
Message-ID: <310309.rc1623223515@nixpkgs.nixlore.dev>
In-Reply-To: <310309.rc1621342261@nixpkgs.nixlore.dev>
References: <310309@nixpkgs.nixlore.dev> <310309.rc1621342261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310309#discussion_r1623223515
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

Ok! Here is the relevant ROOT PR, for the record: https://github.com/root-project/root/pull/14395
