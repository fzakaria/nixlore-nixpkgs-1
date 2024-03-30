From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch*: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 22:33:05 +0000
Message-ID: <300302.rc1545505820@nixpkgs.nixlore.dev>
In-Reply-To: <300302.patch.f7b7ec3fe830@nixpkgs.nixlore.dev>
References: <300302@nixpkgs.nixlore.dev> <300302.patch.f7b7ec3fe830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300302#discussion_r1545505820
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
> -  config, cudaSupport ? config.cudaSupport, cudaPackages,
> +  config, cudaSupport ? config.cudaSupport, cudaPackages, autoAddDriverRunpath,

Same as in the other PR: the current style is whatever it is but we don't have to make new arguments adhere to it (vote for one per line)
