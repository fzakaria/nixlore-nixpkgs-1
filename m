From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.simplisafe-python: 2023.10.0 -> 2023.12.0
Date: Fri, 22 Dec 2023 15:10:30 +0000
Message-ID: <276046.rc1435147618@nixpkgs.nixlore.dev>
In-Reply-To: <276046.patch.2293e04065f7@nixpkgs.nixlore.dev>
References: <276046@nixpkgs.nixlore.dev> <276046.patch.2293e04065f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276046#discussion_r1435147618
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplisafe-python/default.nix b/pkgs/development/python-modules/simplisafe-python/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "simplisafe-python";
> -  version = "2023.10.0";
> +  version = "2023.12.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
