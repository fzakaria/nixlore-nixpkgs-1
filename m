From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.napari-nifti: init at 0.0.17
Date: Sun, 01 Dec 2024 23:29:48 +0000
Message-ID: <334471.rc1865054305@nixpkgs.nixlore.dev>
In-Reply-To: <334471.rc1865005818@nixpkgs.nixlore.dev>
References: <334471@nixpkgs.nixlore.dev> <334471.rc1865005818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334471#discussion_r1865054305
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/medvol/default.nix b/pkgs/development/python-modules/medvol/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  setuptools,
> +  numpy,
> +  simpleitk,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "medvol";
> +  version = "0.0.6";

Bumped both medvol and napari-nifti versions.
