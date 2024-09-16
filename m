From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Mon, 16 Sep 2024 15:12:56 +0000
Message-ID: <312381.rc1761352978@nixpkgs.nixlore.dev>
In-Reply-To: <312381.rc1693212781@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.rc1693212781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1761352978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5816,7 +5816,9 @@ self: super: with self; {
>  
>    ifconfig-parser = callPackage ../development/python-modules/ifconfig-parser { };
>  
> -  ifcopenshell = callPackage ../development/python-modules/ifcopenshell { };
> +  ifcopenshell = callPackage ../development/python-modules/ifcopenshell {
> +    inherit (pkgs) libxml2;

there is also a python package called libxml2
