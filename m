From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 18 Jun 2024 22:48:10 +0000
Message-ID: <311198.rc1645189806@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1645189806
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -21,12 +21,12 @@ buildPythonPackage rec {
> [...]
>  
> -  doCheck = pythonOlder "3.12"; # distutils usage
> -
> -  checkPhase = ''
> -    ${python.interpreter} test.py
> -  '';
> +  # marked disabled not broken following comments on PR
> +  # https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1623663114

```suggestion
```

IMO this comment should be removed
