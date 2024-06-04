From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 1.7.2 -> 1.8.1; python312Packages.pygit2: 1.14.1 -> 1.15.0
Date: Tue, 04 Jun 2024 20:53:26 +0000
Message-ID: <317275.rc1626591362@nixpkgs.nixlore.dev>
In-Reply-To: <317275.patch.602760ce42b8@nixpkgs.nixlore.dev>
References: <317275@nixpkgs.nixlore.dev> <317275.patch.602760ce42b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317275#discussion_r1626591362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -34,13 +35,14 @@ stdenv.mkDerivation rec {
> [...]
> +    hash = "sha256-J2rCxTecyLbbDdsyBWn9w7r3pbKRMkI9E7RvRgAqBdY=";
>    };
>  
>    cmakeFlags =
>      [
>        "-DUSE_HTTP_PARSER=system"
>        "-DUSE_SSH=ON"
> +      "-DUSE_GSSAPI=ON"

I am not sure if we should turn this on by default. Openssh has it off IIRC
