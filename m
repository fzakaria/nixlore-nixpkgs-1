From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.weatherflow4py: 1.0.6 -> 1.2.0
Date: Sun, 22 Sep 2024 13:30:47 +0000
Message-ID: <343559.rc1770555972@nixpkgs.nixlore.dev>
In-Reply-To: <343559.patch.8459d1146fdf@nixpkgs.nixlore.dev>
References: <343559@nixpkgs.nixlore.dev> <343559.patch.8459d1146fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343559#discussion_r1770555972
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weatherflow4py/default.nix b/pkgs/development/python-modules/weatherflow4py/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "weatherflow4py";
> -  version = "1.0.6";
> +  version = "1.2.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.12";
```
