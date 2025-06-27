From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.property-cached: init at 1.6.4
Date: Fri, 27 Jun 2025 16:24:10 +0000
Message-ID: <417884.rc2172387021@nixpkgs.nixlore.dev>
In-Reply-To: <417884.rc2172090868@nixpkgs.nixlore.dev>
References: <417884@nixpkgs.nixlore.dev> <417884.rc2172090868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417884#discussion_r2172387021
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/property-cached/default.nix b/pkgs/development/python-modules/property-cached/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitHub,
> +  freezegun,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "property-cached";
> +  version = "1.6.4";

This seemed unintuitive at first, given that the project does not have a `pyproject.toml` file, but together with `build-system = [ setuptools ];` it does indeed work. 🤯 👍🏻
