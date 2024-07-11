From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: use correct Python version
Date: Thu, 11 Jul 2024 14:16:44 +0000
Message-ID: <326044.rc1674096245@nixpkgs.nixlore.dev>
In-Reply-To: <326044.rc1672896618@nixpkgs.nixlore.dev>
References: <326044@nixpkgs.nixlore.dev> <326044.rc1672896618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326044#discussion_r1674096245
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29582,6 +29582,7 @@ with pkgs;
>  
>    blender = callPackage  ../applications/misc/blender {
>      openexr = openexr_3;
> +    python3Packages = python311Packages;

Added check to assert correct version from variable in source.
