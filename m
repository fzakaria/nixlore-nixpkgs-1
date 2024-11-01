From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fslpy: init at 3.21.0
Date: Fri, 01 Nov 2024 22:18:38 +0000
Message-ID: <329952.rc1826342249@nixpkgs.nixlore.dev>
In-Reply-To: <329952.patch.75c3ed6d05d1@nixpkgs.nixlore.dev>
References: <329952@nixpkgs.nixlore.dev> <329952.patch.75c3ed6d05d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329952#discussion_r1826342249
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fslpy/default.nix b/pkgs/development/python-modules/fslpy/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "fslpy";
> +  version = "3.21.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchgit {

Use fetchFromGitLab with domain = "https://git.fmrib.ox.ac.uk"
