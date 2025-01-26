From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 08:50:02 +0000
Message-ID: <372510.rc1929695817@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929695817
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  buildPythonPackage,
> +  colormath,
> +  fetchPypi,
> +  lib,
> +}:
> +
> +buildPythonPackage rec {

- I think the boolean attribute `pyproject` should be added.
- Tests? What about them?
- While there are no enforced rules about the attribute order, make them consistent within all the files you're introducing. (e.g., `pname` then `version`).
