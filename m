From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.discovery30303: 0.2.1 -> 0.3.2
Date: Tue, 25 Jun 2024 20:56:28 +0000
Message-ID: <322362.rc1653551492@nixpkgs.nixlore.dev>
In-Reply-To: <322362.patch.2dbfc3818a9a@nixpkgs.nixlore.dev>
References: <322362@nixpkgs.nixlore.dev> <322362.patch.2dbfc3818a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322362#discussion_r1653551492
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discovery30303/default.nix b/pkgs/development/python-modules/discovery30303/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "discovery30303";
> -  version = "0.2.1";
> +  version = "0.3.2";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
