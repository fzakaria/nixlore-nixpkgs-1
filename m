From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.napari-nifti: init at 0.0.17
Date: Sun, 01 Dec 2024 20:27:40 +0000
Message-ID: <334471.rc1865005991@nixpkgs.nixlore.dev>
In-Reply-To: <334471.patch.b17b5e480591@nixpkgs.nixlore.dev>
References: <334471@nixpkgs.nixlore.dev> <334471.patch.b17b5e480591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334471#discussion_r1865005991
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-nifti/default.nix b/pkgs/development/python-modules/napari-nifti/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  setuptools,
> +  medvol,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "napari-nifti";
> +  version = "0.0.14";

Upstream is now at 0.0.17.
