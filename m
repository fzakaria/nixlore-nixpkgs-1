From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Thu, 07 Nov 2024 11:49:27 +0000
Message-ID: <272838.c2462034649@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2462034649
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got local mismatch without cuda
> 
> ```
> $ nix-build --system aarch64-linux -A python312Packages.tensorflow -j0
> ...
> error: hash mismatch in fixed-output derivation '/nix/store/icicrg8manx86yywyyf0d833ckxnb9za-tensorflow-2.14.0-deps.tar.gz.drv':
>                 specified: sha256-ktEpU1YyedNpssuJTqsqS+XeY5NFNFnH1fuHsm4NRSY=
>                    got:    sha256-85xKq/gKO9Klt56OBCowTFhYvz+61vSofODFGUio17s=
> ```
> 
> it is possible to download ofborg-built outputs?

Good question!

@NixOS/infra any ideas regarding this?
