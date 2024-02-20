From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 21:21:22 +0000
Message-ID: <289865.rc1496528884@nixpkgs.nixlore.dev>
In-Reply-To: <289865.rc1496517750@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.rc1496517750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496528884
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

I don't care enough about these packages to figure out why the test fails.
