From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: replace pythonImportCheck(s) with pythonImportsCheck
Date: Mon, 09 Sep 2024 18:56:44 +0000
Message-ID: <340818.rc1750769358@nixpkgs.nixlore.dev>
In-Reply-To: <340818.patch.3a512f25b895@nixpkgs.nixlore.dev>
References: <340818@nixpkgs.nixlore.dev> <340818.patch.3a512f25b895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340818#discussion_r1750769358
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfunctional/default.nix b/pkgs/development/python-modules/pyfunctional/default.nix
> @@ -34,7 +34,7 @@ buildPythonPackage rec {
>    ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
> -  pythonImportCheck = "pyfunctional";
> +  pythonImportsCheck = "pyfunctional";

```suggestion
  pythonImportsCheck = "functional";
```
