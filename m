From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.scikit-build-core: 0.9.6 -> 0.10.5; python312Packages.nanobind: use tensorflow-bin
Date: Sat, 24 Aug 2024 00:28:15 +0000
Message-ID: <336897.rc1729628628@nixpkgs.nixlore.dev>
In-Reply-To: <336897.patch.53158decf52c@nixpkgs.nixlore.dev>
References: <336897@nixpkgs.nixlore.dev> <336897.patch.53158decf52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336897#discussion_r1729628628
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
> @@ -23,62 +30,55 @@
> [...]
> +  build-system = [
>      hatch-vcs
>      hatchling
>    ];
>  
> -  propagatedBuildInputs =
> -    [ packaging ]
> +  dontUseCmakeConfigure = true;

What pulls in cmake?
