From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Tue, 01 Jul 2025 17:08:17 +0000
Message-ID: <420916.rc2178129693@nixpkgs.nixlore.dev>
In-Reply-To: <420916.patch.6797d8a8d186@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev> <420916.patch.6797d8a8d186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#discussion_r2178129693
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
> @@ -20,14 +20,16 @@
>  
>  buildPythonPackage rec {
>    pname = "ase";
> -  version = "3.25.0";
> +  version = "3.25.0-unstable-2025-06-24";
>    pyproject = true;
>  
>    disabled = isPy27;

```suggestion
```
We shouldn't need this anymore (not supporting python2 except for a small number of whitelisted packages)
