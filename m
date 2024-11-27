From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dask-awkward: 2024.9.0 -> 2024.11.0
Date: Wed, 27 Nov 2024 10:14:35 +0000
Message-ID: <359517.rc1860387069@nixpkgs.nixlore.dev>
In-Reply-To: <359517.patch.f6413abd1935@nixpkgs.nixlore.dev>
References: <359517@nixpkgs.nixlore.dev> <359517.patch.f6413abd1935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359517#discussion_r1860387069
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
> @@ -27,7 +27,7 @@
>  
>  buildPythonPackage rec {
>    pname = "dask-awkward";
> -  version = "2024.9.0";
> +  version = "2024.11.0";

Isn't it odd how the hash didn't change? The upstream diff is not empty.
Also in https://github.com/NixOS/nixpkgs/pull/359521/files
