From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.tablib: 3.6.1 -> 3.7.0
Date: Thu, 05 Dec 2024 00:51:10 +0000
Message-ID: <361781.rc1870468473@nixpkgs.nixlore.dev>
In-Reply-To: <361781.patch.b2041ab9becb@nixpkgs.nixlore.dev>
References: <361781@nixpkgs.nixlore.dev> <361781.patch.b2041ab9becb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361781#discussion_r1870468473
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tablib/default.nix b/pkgs/development/python-modules/tablib/default.nix
> @@ -18,14 +18,14 @@
>  
>  buildPythonPackage rec {
>    pname = "tablib";
> -  version = "3.6.1";
> +  version = "3.7.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
