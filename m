From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Fri, 18 Apr 2025 22:39:51 +0000
Message-ID: <399040.rc2051208370@nixpkgs.nixlore.dev>
In-Reply-To: <399040.rc2050773124@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.rc2050773124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2051208370
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bullet/default.nix b/pkgs/development/libraries/bullet/default.nix
> @@ -51,10 +39,6 @@ stdenv.mkDerivation rec {
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        "-DOPENGL_FOUND=true"

There are some build issues (missing symbols etc.) for each of the rest of the declarations. I will remove the OPENGL_FOUND= one. 👍
