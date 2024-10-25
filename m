From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scienceplots: init at 2.1.1
Date: Fri, 25 Oct 2024 16:31:12 +0000
Message-ID: <318346.rc1817012324@nixpkgs.nixlore.dev>
In-Reply-To: <318346.rc1814399645@nixpkgs.nixlore.dev>
References: <318346@nixpkgs.nixlore.dev> <318346.rc1814399645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318346#discussion_r1817012324
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scienceplots/package.nix b/pkgs/by-name/sc/scienceplots/package.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, python3Packages
> +, fetchPypi
> +}:
> +
> +python3Packages.buildPythonPackage rec {

If you put them in python-modules, they will be available for all Python versions. In by-name they will only be available for one version.
