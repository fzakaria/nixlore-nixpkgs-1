From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 24 Jul 2024 15:59:48 +0000
Message-ID: <327437.rc1690072731@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1690072731
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2521,6 +2521,10 @@ self: super: with self; {
>  
>    contourpy = callPackage ../development/python-modules/contourpy { };
>  
> +  contourpy-numpy_2 = contourpy.override {

Should this go to python2-packages.nix?
