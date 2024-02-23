From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-benchmark: fix tests
Date: Fri, 23 Feb 2024 23:29:49 +0000
Message-ID: <291006.rc1501268121@nixpkgs.nixlore.dev>
In-Reply-To: <291006.patch.ca63a1b87be6@nixpkgs.nixlore.dev>
References: <291006@nixpkgs.nixlore.dev> <291006.patch.ca63a1b87be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291006#discussion_r1501268121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
> @@ -33,10 +33,24 @@ buildPythonPackage rec {
>    };
>  
>    patches = [
> +    #  replace distutils.spawn.find_executable with shutil.which

```suggestion
    # replace distutils.spawn.find_executable with shutil.which
```
nit, just ignore if nothing else will be changed
