From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-06-18 -> 0-unstable-2025-06-27
Date: Thu, 03 Jul 2025 12:12:25 +0000
Message-ID: <420704.rc2182629529@nixpkgs.nixlore.dev>
In-Reply-To: <420704.rc2177082084@nixpkgs.nixlore.dev>
References: <420704@nixpkgs.nixlore.dev> <420704.rc2177082084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420704#discussion_r2182629529
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -35,17 +35,17 @@
>  
>  let
>    # Note: The cacert version is synthetic and must match the version in the package's CMake
> -  cacert_version = "2023-12-12";
> +  cacert_version = "2025-05-20";

We already use the one from nixpkgs https://github.com/NixOS/nixpkgs/blob/55c8c35e5077fab914e14dcb53f895a894927045/pkgs/by-name/la/ladybird/package.nix#L78

The fake version is a leftover from a previous version of the package and could be probably scripted/patched away.

Using the _system_ one would be nice but it probably requires more invasive patching
