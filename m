From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Tue, 16 Jul 2024 10:31:37 +0000
Message-ID: <327444.rc1679160153@nixpkgs.nixlore.dev>
In-Reply-To: <327444.rc1678997088@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.rc1678997088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1679160153
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -24,10 +24,9 @@
>    numpy,
>    scipy,
>    matplotlib,
> -  h5py-mpi,
> +  h5py,
>    cython,
>    autograd,
> -  mpi4py,

The `checkPhase` of it performs such a check that runs `mpiexec` directly.
