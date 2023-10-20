From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: add release- prefix to version string
Date: Fri, 20 Oct 2023 19:27:02 +0000
Message-ID: <262324.rc1367417215@nixpkgs.nixlore.dev>
In-Reply-To: <262324.rc1367412995@nixpkgs.nixlore.dev>
References: <262324@nixpkgs.nixlore.dev> <262324.rc1367412995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262324#discussion_r1367417215
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
> @@ -36,7 +36,7 @@ buildDotnetModule rec {
>    dontDotnetFixup = true;
>  
>    preBuild = ''
> -    make VERSION=${version} version
> +    make VERSION=release-${version} version

Maybe we can just use ${engine.build} ?
