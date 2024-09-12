From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.eth-account: 0.9.0 -> 0.13.3
Date: Thu, 12 Sep 2024 01:35:38 +0000
Message-ID: <341210.rc1755960473@nixpkgs.nixlore.dev>
In-Reply-To: <341210.patch.365ab88793c8@nixpkgs.nixlore.dev>
References: <341210@nixpkgs.nixlore.dev> <341210.patch.365ab88793c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341210#discussion_r1755960473
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
> @@ -16,15 +16,15 @@
>  
>  buildPythonPackage rec {
>    pname = "eth-account";
> -  version = "0.9.0";
> +  version = "0.13.3";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and specify `build-system`.
