From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Wed, 17 Jul 2024 14:59:41 +0000
Message-ID: <327444.rc1681214626@nixpkgs.nixlore.dev>
In-Reply-To: <327444.rc1680949442@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.rc1680949442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1681214626
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -39,10 +39,12 @@ buildPythonPackage rec {
>      ./mpi4py-requirement.patch
>    ];
>  
> -  # avoid strict pinning of numpy
> +  # avoid strict pinning of numpy and mpi4py
>    postPatch = ''

However, for the mpi4py dependency it did work, thanks!
