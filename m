From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 18:21:27 +0000
Message-ID: <298687.rc1536875275@nixpkgs.nixlore.dev>
In-Reply-To: <298687.patch.ad60a863f11b@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev> <298687.patch.ad60a863f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#discussion_r1536875275
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-keys/default.nix b/pkgs/development/python-modules/eth-keys/default.nix
> @@ -16,17 +17,21 @@
>  
>  buildPythonPackage rec {
>    pname = "eth-keys";
> -  version = "0.4.0";
> -  format = "setuptools";
> +  version = "0.5.0";
> +  pyproject = true;
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
