From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 12:22:27 +0000
Message-ID: <327437.rc1734578599@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734578599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2521,6 +2521,10 @@ self: super: with self; {
>  
>    contourpy = callPackage ../development/python-modules/contourpy { };
>  
> +  contourpy-numpy_2 = contourpy.override {

This would mean the package is called contourpy-numpy and is major version 2 which doesn't go well with our current naming standard.

We should probably name it contourpy_numpy2 instead or something similar.
