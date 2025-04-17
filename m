From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mpi4py: fix tests in darwin sandbox
Date: Thu, 17 Apr 2025 14:01:40 +0000
Message-ID: <399454.rc2049024897@nixpkgs.nixlore.dev>
In-Reply-To: <399454.patch.0341e0026a80@nixpkgs.nixlore.dev>
References: <399454@nixpkgs.nixlore.dev> <399454.patch.0341e0026a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399454#discussion_r2049024897
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -49,6 +49,8 @@ buildPythonPackage rec {
>      "demo/futures/test_futures.py"
>    ];
>  
> +  __darwinAllowLocalNetworking = true;

Hmm I wonder why did @qbisi testified that wasn't needed. How do you explain it @GaetanLepage ? I read https://github.com/NixOS/nix/pull/11488/files and I have no idea.
