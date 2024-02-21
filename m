From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.azure-eventhub: 5.11.5 -> 5.11.6
Date: Wed, 21 Feb 2024 05:44:49 +0000
Message-ID: <290322.rc1496940983@nixpkgs.nixlore.dev>
In-Reply-To: <290322.patch.4836d98cfd6a@nixpkgs.nixlore.dev>
References: <290322@nixpkgs.nixlore.dev> <290322.patch.4836d98cfd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290322#discussion_r1496940983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-eventhub/default.nix b/pkgs/development/python-modules/azure-eventhub/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "azure-eventhub";
> -  version = "5.11.5";
> +  version = "5.11.6";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
