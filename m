From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.zodbpickle: 3.3 -> 4.0
Date: Thu, 06 Jun 2024 17:24:08 +0000
Message-ID: <317652.rc1629948040@nixpkgs.nixlore.dev>
In-Reply-To: <317652.patch.bde752dab572@nixpkgs.nixlore.dev>
References: <317652@nixpkgs.nixlore.dev> <317652.patch.bde752dab572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317652#discussion_r1629948040
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zodbpickle/default.nix b/pkgs/development/python-modules/zodbpickle/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "zodbpickle";
> -  version = "3.3";
> +  version = "4.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
