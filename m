From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: unstable-2022-11-07 -> unstable-2023-09-14
Date: Mon, 29 Jul 2024 15:48:09 +0000
Message-ID: <330854.rc1695465810@nixpkgs.nixlore.dev>
In-Reply-To: <330854.rc1695459783@nixpkgs.nixlore.dev>
References: <330854@nixpkgs.nixlore.dev> <330854.rc1695459783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330854#discussion_r1695465810
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-fuzzy/default.nix b/pkgs/development/python-modules/scikit-fuzzy/default.nix
> @@ -57,10 +32,11 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      matplotlib
> -    nose
>      pytest7CheckHook
>    ];
>  
> +  checkPhase = "rm -rf build";

Whoops indeed, fixed
