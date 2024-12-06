From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bottleneck: 1.4.0 -> 1.4.2
Date: Fri, 06 Dec 2024 14:57:57 +0000
Message-ID: <362383.rc1873471863@nixpkgs.nixlore.dev>
In-Reply-To: <362383.patch.498e1d12d265@nixpkgs.nixlore.dev>
References: <362383@nixpkgs.nixlore.dev> <362383.patch.498e1d12d265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362383#discussion_r1873471863
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "bottleneck";
> -  version = "1.4.0";
> +  version = "1.4.2";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
