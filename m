From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 18:21:57 +0000
Message-ID: <298687.rc1536875363@nixpkgs.nixlore.dev>
In-Reply-To: <298687.patch.ca83cf515c04@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev> <298687.patch.ca83cf515c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#discussion_r1536875363
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-keyfile/default.nix b/pkgs/development/python-modules/eth-keyfile/default.nix
> @@ -10,18 +11,22 @@
>  
>  buildPythonPackage rec {
>    pname = "eth-keyfile";
> -  version = "0.6.0";
> -  format = "setuptools";
> +  version = "0.8.0";
> +  pyproject = true;
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
