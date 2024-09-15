From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.brotlicffi: fix cross, clean up
Date: Sun, 15 Sep 2024 22:33:01 +0000
Message-ID: <342038.rc1760367015@nixpkgs.nixlore.dev>
In-Reply-To: <342038.patch.bc2299d6df05@nixpkgs.nixlore.dev>
References: <342038@nixpkgs.nixlore.dev> <342038.patch.bc2299d6df05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342038#discussion_r1760367015
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
> @@ -30,6 +31,11 @@ buildPythonPackage rec {
>      pycparser
>    ];
>  
> +  nativeBuildInputs = [
> +    buildPackages.stdenv.cc

compiler targetting build  should go in `depsBuildBuild`


Add comments and commit msgs
