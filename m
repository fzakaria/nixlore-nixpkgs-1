From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Tue, 23 Sep 2025 12:24:43 +0000
Message-ID: <402608.rc2372146918@nixpkgs.nixlore.dev>
In-Reply-To: <402608.patch.fed53c1e4d69@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.patch.fed53c1e4d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2372146918
X-GitHub-Login: dotlambda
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

Please fetch from the source: https://github.com/Toporin/pybitcointools. You'll have to ask upstream to create the missing tag.
