From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Mon, 24 Jun 2024 10:23:06 +0000
Message-ID: <322042.rc1650768755@nixpkgs.nixlore.dev>
In-Reply-To: <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1650768755
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -10,13 +11,21 @@
> [...]
> +  torchvision,
> +  webdataset,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "ffcv";
>    version = "1.0.0";
>    format = "setuptools";

Upkeep/refactoring/not mandatory: `format = "pyproject"` and `build-system = [ setuptools ]` are the preferred alternative.
