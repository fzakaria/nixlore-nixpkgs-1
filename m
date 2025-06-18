From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-keyvault-administration: 4.5.0 -> 4.6.0
Date: Wed, 18 Jun 2025 20:22:21 +0000
Message-ID: <417643.rc2155430222@nixpkgs.nixlore.dev>
In-Reply-To: <417643.patch.8bc030b53688@nixpkgs.nixlore.dev>
References: <417643@nixpkgs.nixlore.dev> <417643.patch.8bc030b53688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417643#discussion_r2155430222
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-keyvault-administration/default.nix b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
> @@ -11,15 +11,15 @@
>  
>  buildPythonPackage rec {
>    pname = "azure-keyvault-administration";
> -  version = "4.5.0";
> +  version = "4.6.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
