From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 14 Oct 2024 19:21:55 +0000
Message-ID: <328247.rc1799977247@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1799977247
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -240,6 +238,7 @@ buildPythonPackage rec {
>        # Allow setting PYTHON_LIB_REL_PATH with an environment variable.
>        # https://github.com/pytorch/pytorch/pull/128419
>        ./passthrough-python-lib-rel-path.patch
> +      ./0001-cmake.py-propagate-cmakeFlags-from-environment.patch

I tried to rebuild this, and missed the patch.
