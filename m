From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Mon, 17 Mar 2025 16:08:24 +0000
Message-ID: <390706.rc1999116486@nixpkgs.nixlore.dev>
In-Reply-To: <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r1999116486
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -168,8 +165,6 @@ stdenv.mkDerivation rec {
>        "-Dfitsio=OFF"
>        "-Dgnuinstall=ON"
>        "-Dmathmore=ON"
> -      "-Dmysql=OFF"
> -      "-Dpgsql=OFF"

`mysql` and `pgsql` are disabled now in ROOT by default.
