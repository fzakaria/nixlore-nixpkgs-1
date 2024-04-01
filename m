From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ml-dtypes: 0.3.2 -> 0.4.0
Date: Mon, 01 Apr 2024 22:24:30 +0000
Message-ID: <300752.rc1546917510@nixpkgs.nixlore.dev>
In-Reply-To: <300752.rc1546886784@nixpkgs.nixlore.dev>
References: <300752@nixpkgs.nixlore.dev> <300752.rc1546886784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300752#discussion_r1546917510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -31,6 +31,7 @@ buildPythonPackage rec {
>        --replace "numpy~=1.21.2" "numpy" \
>        --replace "numpy~=1.23.3" "numpy" \
>        --replace "numpy~=1.26.0" "numpy" \
> +      --replace "numpy==2.0.0rc1" "numpy" \

```
ERROR Missing dependencies:
        numpy==2.0.0rc1
        setuptools~=68.1.0
