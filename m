From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Wed, 28 Feb 2024 01:59:59 +0000
Message-ID: <289865.rc1505236243@nixpkgs.nixlore.dev>
In-Reply-To: <289865.rc1496517750@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.rc1496517750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1505236243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -103,16 +88,23 @@ buildPythonPackage rec {
> [...]
> +    ipykernel
> +    pytest-notebook
>      pytestCheckHook
>      voluptuous
>    ];
>  
> +  disabledTests = [
> +    "test_nxpcrypto_create_signature_algorithm"

Can't you just run the test and see if it still fails?
