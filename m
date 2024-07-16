From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Tue, 16 Jul 2024 08:41:25 +0000
Message-ID: <327444.rc1678997088@nixpkgs.nixlore.dev>
In-Reply-To: <327444.r2179600443@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.r2179600443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1678997088
X-GitHub-Login: sheepforce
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

meep works perfectly fine and we are actively using it with MPI. The calculations are heavy and you really want to have MPI support there. Please don't remove and don't break it.
