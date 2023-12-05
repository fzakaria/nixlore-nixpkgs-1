From: "Delta456" <Delta456@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2023.44 -> 2023.48
Date: Tue, 05 Dec 2023 13:06:25 +0000
Message-ID: <270941.rc1415580240@nixpkgs.nixlore.dev>
In-Reply-To: <270941.rc1415575970@nixpkgs.nixlore.dev>
References: <270941@nixpkgs.nixlore.dev> <270941.rc1415575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270941#discussion_r1415580240
X-GitHub-Login: Delta456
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

There are so many fixes which are pushed in weekly releases. The next release may take 3-4 months from now on.
