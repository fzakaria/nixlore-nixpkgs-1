From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.lifelines: 0.27.8 -> 0.28.0
Date: Tue, 09 Jan 2024 17:52:35 +0000
Message-ID: <279733.rc1446422892@nixpkgs.nixlore.dev>
In-Reply-To: <279733.patch.ed49a11828bb@nixpkgs.nixlore.dev>
References: <279733@nixpkgs.nixlore.dev> <279733.patch.ed49a11828bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279733#discussion_r1446422892
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lifelines/default.nix b/pkgs/development/python-modules/lifelines/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "lifelines";
> -  version = "0.27.8";
> +  version = "0.28.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
