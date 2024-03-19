From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.shapely_1_8: normalize pname
Date: Tue, 19 Mar 2024 08:35:57 +0000
Message-ID: <297036.rc1529938302@nixpkgs.nixlore.dev>
In-Reply-To: <297036.patch.a28cab879f70@nixpkgs.nixlore.dev>
References: <297036@nixpkgs.nixlore.dev> <297036.patch.a28cab879f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297036#discussion_r1529938302
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/1.8.nix b/pkgs/development/python-modules/shapely/1.8.nix
> @@ -15,14 +15,15 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "Shapely";
> +  pname = "shapely";
>    version = "1.8.5";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
