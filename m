From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dask-yarn: mark as unsupported on python 3.12
Date: Sun, 12 May 2024 09:33:41 +0000
Message-ID: <310935.rc1597598650@nixpkgs.nixlore.dev>
In-Reply-To: <310935.rc1597544466@nixpkgs.nixlore.dev>
References: <310935@nixpkgs.nixlore.dev> <310935.rc1597544466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310935#discussion_r1597598650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-yarn/default.nix b/pkgs/development/python-modules/dask-yarn/default.nix
> @@ -7,6 +7,7 @@
>  , fetchpatch
>  , grpcio
>  , pytestCheckHook
> +, pythonAtLeast

Indeed it works ! Thanks @illustris
