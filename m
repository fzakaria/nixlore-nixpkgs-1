From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysunspec2: init at 1.2.1
Date: Tue, 22 Apr 2025 10:56:40 +0000
Message-ID: <399797.rc2053870719@nixpkgs.nixlore.dev>
In-Reply-To: <399797@nixpkgs.nixlore.dev>
References: <399797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399797#discussion_r2053870719
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pysunspec2/package.nix b/pkgs/by-name/py/pysunspec2/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  python3,
> +  fetchPypi,
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

This should go in python-packages not by-name, to ensure it is configured correctly for all Python versions.
