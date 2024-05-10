From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docplex: fix build
Date: Fri, 10 May 2024 22:06:47 +0000
Message-ID: <310672.rc1597265192@nixpkgs.nixlore.dev>
In-Reply-To: <310672.patch.d9f156d4fd6e@nixpkgs.nixlore.dev>
References: <310672@nixpkgs.nixlore.dev> <310672.patch.d9f156d4fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310672#discussion_r1597265192
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docplex/default.nix b/pkgs/development/python-modules/docplex/default.nix
> @@ -10,14 +11,24 @@
>  buildPythonPackage rec {
>    pname = "docplex";
>    version = "2.27.239";
> -  format = "setuptools";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
