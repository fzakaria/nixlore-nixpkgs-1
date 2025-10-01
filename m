From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Wed, 01 Oct 2025 20:58:26 +0000
Message-ID: <402608.rc2395885721@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2372146918@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2372146918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2395885721
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  base58,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pycryptotools";
> +  version = "0.3.1";
> +
> +  src = fetchPypi {

No update since last week, maybe we should stay with pypi version.
