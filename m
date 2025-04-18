From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Fri, 18 Apr 2025 23:40:17 +0000
Message-ID: <399040.rc2051248705@nixpkgs.nixlore.dev>
In-Reply-To: <399040.rc2050765991@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.rc2050765991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2051248705
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -24,17 +21,6 @@ stdenv.mkDerivation {
>      hash = "sha256-GXea4+OIFyAhTqmDh2q+ewTUqI92ikOsa2s83UH2r58=";
>    };
>  
> -  postPatch =
> -    lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      substituteInPlace src/linker.cpp \
> -          --replace-fail '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk' ${MacOSX-SDK}
> -    ''

Correct. Updating.
