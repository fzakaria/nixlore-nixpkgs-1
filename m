From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmic: fix maintainer name and indentation
Date: Wed, 12 Feb 2025 17:21:39 +0000
Message-ID: <381431.rc1953097937@nixpkgs.nixlore.dev>
In-Reply-To: <381431.rc1952474528@nixpkgs.nixlore.dev>
References: <381431@nixpkgs.nixlore.dev> <381431.rc1952474528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381431#discussion_r1953097937
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
> @@ -144,7 +144,6 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Open and full-featured framework for image processing";
>      mainProgram = "gmic";
>      license = lib.licenses.cecill21;
> -    maintainers = [ ];
> -    platforms = lib.platforms.unix;

If you are referring to the build failure caused by a recent treewide, it has already been fixed (there was an invalid value inside the `maintainers` field).
