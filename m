From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.correctionlib: fix build
Date: Sun, 11 Feb 2024 20:26:17 +0000
Message-ID: <288112.rc1485658972@nixpkgs.nixlore.dev>
In-Reply-To: <288112.patch.9c1643718655@nixpkgs.nixlore.dev>
References: <288112@nixpkgs.nixlore.dev> <288112.patch.9c1643718655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288112#discussion_r1485658972
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/correctionlib/default.nix b/pkgs/development/python-modules/correctionlib/default.nix
> @@ -2,6 +2,7 @@
>  , buildPythonPackage
>  , fetchPypi
>  , cmake
> +, fsspec

This belongs to `python3Packages.awkward.propagatedBuildInputs` instead: https://github.com/scikit-hep/awkward/issues/2970
