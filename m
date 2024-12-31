From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [python] fix 3.13 support for pylsp and dev tools
Date: Tue, 31 Dec 2024 14:33:20 +0000
Message-ID: <369668.rc1900140416@nixpkgs.nixlore.dev>
In-Reply-To: <369668.patch.09d6a2f64f37@nixpkgs.nixlore.dev>
References: <369668@nixpkgs.nixlore.dev> <369668.patch.09d6a2f64f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369668#discussion_r1900140416
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -12,16 +12,16 @@
>  
>  buildPythonPackage rec {
>    pname = "astroid";
> -  version = "3.3.5"; # Check whether the version is compatible with pylint
> +  version = "3.3.8"; # Check whether the version is compatible with pylint

https://github.com/pylint-dev/pylint/blob/c28580be76fe1ec55a6cac41833c0bd68070d2f7/requirements_test_min.txt#L3
