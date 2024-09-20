From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 20 Sep 2024 07:10:19 +0000
Message-ID: <342749.rc1768100557@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.ce8c7f66e9e2@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.ce8c7f66e9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1768100557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeCheckInputs = [ pyyaml ];
> +  checkPhase = "cd bindings/python && python tests.py";
> +
> +  pythonImportsCheck = [ "ckzg" ];
> +
> +  meta = {
> +    description = "A minimal implementation of the Polynomial Commitments API for EIP-4844 and EIP-7594.";

```suggestion
    description = "Minimal implementation of the Polynomial Commitments API for EIP-4844 and EIP-7594";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
