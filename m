From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pypdf: 4.2.0 -> 4.3.1
Date: Tue, 23 Jul 2024 18:30:20 +0000
Message-ID: <328940.rc1688520270@nixpkgs.nixlore.dev>
In-Reply-To: <328940.patch.ab5a40ef7fc6@nixpkgs.nixlore.dev>
References: <328940@nixpkgs.nixlore.dev> <328940.patch.ab5a40ef7fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328940#discussion_r1688520270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
> @@ -36,7 +36,7 @@ buildPythonPackage rec {
>      rev = "refs/tags/${version}";
>      # fetch sample files used in tests
>      fetchSubmodules = true;
> -    hash = "sha256-ksLpxfRxrNVXezF0VjbAqadpF6bv/SAOOnCKabhugo0=";
> +    hash = "sha256-wSF20I5WaxRoN0n0jxB5O3mAAIOxP/TclYBTRAUwYHo=";
>    };

Wait a second, we should update the substituteInPlace
