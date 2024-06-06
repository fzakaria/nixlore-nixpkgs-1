From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: fix return value of subtest function
Date: Thu, 06 Jun 2024 12:02:53 +0000
Message-ID: <317582.rc1629396073@nixpkgs.nixlore.dev>
In-Reply-To: <317582.rc1628570934@nixpkgs.nixlore.dev>
References: <317582@nixpkgs.nixlore.dev> <317582.rc1628570934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317582#discussion_r1629396073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -118,6 +119,10 @@ buildPythonPackage rec {
>        "mypyc/test/test_run.py"
>      ];
>  
> +  passthru.tests = {
> +    inherit (nixosTests) nixos-test-driver;

Just moved that over #317724
