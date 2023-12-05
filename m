From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2023.44 -> 2023.48
Date: Tue, 05 Dec 2023 13:19:13 +0000
Message-ID: <270941.rc1415598046@nixpkgs.nixlore.dev>
In-Reply-To: <270941.rc1415575970@nixpkgs.nixlore.dev>
References: <270941@nixpkgs.nixlore.dev> <270941.rc1415575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270941#discussion_r1415598046
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -1,20 +1,20 @@
>  { lib, stdenv, fetchFromGitHub, glfw, freetype, openssl, makeWrapper, upx, boehmgc, xorg, binaryen, darwin }:
>  
>  let
> -  version = "weekly.2023.44";
> +  version = "weekly.2023.48";

IMO there should be two versions of vlang in nixpkgs then.
https://github.com/vlang/v/releases/tag/0.4.3 should be regular ``vlang``.
https://github.com/vlang/v/releases/tag/weekly.2023.48 should be ``vlang-weekly`` (``vlang-beta`` might work as well).
You could go even farther and make ``vlang-git`` that just pulls master directly as well.

Regardless, this PR should be using ``0.4.3``, since base derivations are supposed to be using stable releases.
