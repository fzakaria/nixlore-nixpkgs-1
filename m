From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.publicsuffixlist: 0.10.0.20231026 -> 0.10.0.20231028
Date: Sat, 28 Oct 2023 09:54:10 +0000
Message-ID: <263924.rc1375226278@nixpkgs.nixlore.dev>
In-Reply-To: <263924.patch.0532c14154f0@nixpkgs.nixlore.dev>
References: <263924@nixpkgs.nixlore.dev> <263924.patch.0532c14154f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263924#discussion_r1375226278
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "publicsuffixlist";
> -  version = "0.10.0.20231026";
> +  version = "0.10.0.20231028";
>    format = "setuptools";

Please start converting setuptools format to PEP517 builds.

```
publicsuffixlist> !!
publicsuffixlist> 
publicsuffixlist>         ********************************************************************************
publicsuffixlist>         Please avoid running ``setup.py`` directly.
publicsuffixlist>         Instead, use pypa/build, pypa/installer or other
publicsuffixlist>         standards-based tools.
publicsuffixlist> 
publicsuffixlist>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
publicsuffixlist>         ********************************************************************************
publicsuffixlist> 
publicsuffixlist> !!
```

```suggestion
  pyproject = true;
```
