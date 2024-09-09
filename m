From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: replace pythonImportCheck(s) with pythonImportsCheck
Date: Mon, 09 Sep 2024 19:14:10 +0000
Message-ID: <340818.rc1750798868@nixpkgs.nixlore.dev>
In-Reply-To: <340818.patch.b9a93e0c2b12@nixpkgs.nixlore.dev>
References: <340818@nixpkgs.nixlore.dev> <340818.patch.b9a93e0c2b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340818#discussion_r1750798868
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoparquet/default.nix b/pkgs/development/python-modules/geoparquet/default.nix
> @@ -34,7 +34,7 @@ buildPythonPackage {
>    ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
> -  pythonImportCheck = "geoparquet";
> +  pythonImportsCheck = "geoparquet";

```suggestion
  pythonImportsCheck = [ "geoparquet" ];
```
