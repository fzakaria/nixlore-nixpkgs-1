From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: remove eelco as maintainer from things he no longer maintains
Date: Wed, 21 Aug 2024 08:36:29 +0000
Message-ID: <336287.rc1724664314@nixpkgs.nixlore.dev>
In-Reply-To: <336287.rc1724650131@nixpkgs.nixlore.dev>
References: <336287@nixpkgs.nixlore.dev> <336287.rc1724650131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336287#discussion_r1724664314
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      description = "Small utility to modify the dynamic linker and RPATH of ELF executables";
>      mainProgram = "patchelf";
> -    maintainers = [ maintainers.eelco ];

author, originally, not maintainer in practice anymore.
