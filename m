From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add support for more assemblers in pwntools
Date: Fri, 06 Sep 2024 10:01:07 +0000
Message-ID: <339556.rc1746869312@nixpkgs.nixlore.dev>
In-Reply-To: <339556.patch.e714bc16ef23@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev> <339556.patch.e714bc16ef23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556#discussion_r1746869312
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10690,6 +10690,11 @@ self: super: with self; {
>      debugger = pkgs.gdb;
>    };
>  
> +  pwntools-full = callPackage ../development/python-modules/pwntools {

We use [pypi names](https://github.com/NixOS/nixpkgs/issues/245383) in pythonPackages and there is no such package on pypi: https://pypi.org/project/pwntools-full/.
