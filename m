From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aardwolf: 0.2.11 -> 0.2.12
Date: Wed, 28 May 2025 23:21:14 +0000
Message-ID: <411404.rc2112914026@nixpkgs.nixlore.dev>
In-Reply-To: <411404.patch.db9f6a1122fc@nixpkgs.nixlore.dev>
References: <411404@nixpkgs.nixlore.dev> <411404.patch.db9f6a1122fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411404#discussion_r2112914026
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aardwolf/default.nix b/pkgs/development/python-modules/aardwolf/default.nix
> @@ -24,23 +24,23 @@
>  
>  buildPythonPackage rec {
>    pname = "aardwolf";
> -  version = "0.2.11";
> +  version = "0.2.12";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
