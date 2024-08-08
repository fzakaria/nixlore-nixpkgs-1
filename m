From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python312Packages.homf:_1.0.0_=E2=86=92_1.1.1?=
Date: Thu, 08 Aug 2024 12:59:58 +0000
Message-ID: <333211.rc1709445380@nixpkgs.nixlore.dev>
In-Reply-To: <333211.patch.73fb7b0557f1@nixpkgs.nixlore.dev>
References: <333211@nixpkgs.nixlore.dev> <333211.patch.73fb7b0557f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333211#discussion_r1709445380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
> @@ -39,6 +44,9 @@ buildPythonPackage rec {
>    # nativeCheckInputs = [ pytestCheckHook ];
>    # pytestFlagsArray = [ "-m 'not network'" ];
>  
> +  # (Ab)using `callPackage` as a fix-point operator, so tests can use the `homf` drv
> +  passthru.tests = callPackage ./tests.nix { };

Can you explain what these "tests" do?
