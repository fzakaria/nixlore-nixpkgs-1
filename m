From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2023.44 -> 2023.48
Date: Tue, 05 Dec 2023 13:12:58 +0000
Message-ID: <270941.rc1415589373@nixpkgs.nixlore.dev>
In-Reply-To: <270941.rc1415575970@nixpkgs.nixlore.dev>
References: <270941@nixpkgs.nixlore.dev> <270941.rc1415575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270941#discussion_r1415589373
X-GitHub-Login: chewblacka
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

> There are so many fixes which are pushed in weekly releases. The next release may take 3-4 months from now on.

It's more like 1-2 months. 0.4.3 was 11 Nov, 0.4.2 30th Sep, 0.4.1 3rd Sep, 0.4 1st July. So just under one a month.
But if you want to push upgrades more frequently than that then by all means stick to weekly releases.
