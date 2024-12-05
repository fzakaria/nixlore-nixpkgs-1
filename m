From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dploot: 3.0.0 -> 3.0.3
Date: Thu, 05 Dec 2024 14:18:23 +0000
Message-ID: <361880.rc1871467980@nixpkgs.nixlore.dev>
In-Reply-To: <361880.patch.7dab57af5fd8@nixpkgs.nixlore.dev>
References: <361880@nixpkgs.nixlore.dev> <361880.patch.7dab57af5fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361880#discussion_r1871467980
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dploot/default.nix b/pkgs/development/python-modules/dploot/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "dploot";
> -  version = "3.0.0";
> +  version = "3.0.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.10";
```
