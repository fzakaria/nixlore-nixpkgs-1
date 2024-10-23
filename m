From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-tb-profiler: 0.3.1 -> 0.4.0
Date: Wed, 23 Oct 2024 12:22:52 +0000
Message-ID: <350261.rc1812634585@nixpkgs.nixlore.dev>
In-Reply-To: <350261.patch.74561ffeac40@nixpkgs.nixlore.dev>
References: <350261@nixpkgs.nixlore.dev> <350261.patch.74561ffeac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350261#discussion_r1812634585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-tb-profiler/default.nix b/pkgs/development/python-modules/torch-tb-profiler/default.nix
> @@ -1,32 +1,31 @@
> [...]
>    };
>  in
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "torch_tb_profiler";
>    inherit version;
> -  format = "setuptools";
> +  pyproject = true;

We probably need to introduce build-system now, don't we?
