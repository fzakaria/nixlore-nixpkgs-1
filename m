From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 15 Jun 2024 14:47:55 +0000
Message-ID: <311198.rc1641217107@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1640969003@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1640969003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1641217107
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    setuptools,
>    pkgs,
> -  python,
> -  pythonOlder,
>  }:
>  
> -buildPythonPackage rec {
> +python3Packages.buildPythonPackage rec {

One check seems to fail after having removed the `python3Packages` : https://github.com/NixOS/nixpkgs/actions/runs/9528874875/job/26267015309?pr=311198
