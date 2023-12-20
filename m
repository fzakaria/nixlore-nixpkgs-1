From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.justnimbus: 0.7.2 -> 0.7.3
Date: Wed, 20 Dec 2023 16:23:55 +0000
Message-ID: <275652.rc1432928094@nixpkgs.nixlore.dev>
In-Reply-To: <275652.patch.4be85af63e78@nixpkgs.nixlore.dev>
References: <275652@nixpkgs.nixlore.dev> <275652.patch.4be85af63e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275652#discussion_r1432928094
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/justnimbus/default.nix b/pkgs/development/python-modules/justnimbus/default.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "justnimbus";
> -  version = "0.7.2";
> +  version = "0.7.3";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.10";
```
