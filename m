From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlslite-ng: 0.7.6 -> 0.8.0b1-unstable-2024-06-24
Date: Sun, 14 Jul 2024 16:48:18 +0000
Message-ID: <325873.rc1677168781@nixpkgs.nixlore.dev>
In-Reply-To: <325873.patch.ba5d08be2b00@nixpkgs.nixlore.dev>
References: <325873@nixpkgs.nixlore.dev> <325873.patch.ba5d08be2b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325873#discussion_r1677168781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlslite-ng/default.nix b/pkgs/development/python-modules/tlslite-ng/default.nix
> @@ -1,30 +1,37 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "tlslite-ng";
> -  version = "0.7.6";
> +  version = "0.8.0b1-unstable-2024-06-24";
>    format = "setuptools";

Can we switch that to pyproject = true?
