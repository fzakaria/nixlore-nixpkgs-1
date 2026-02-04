From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Wed, 04 Feb 2026 16:16:42 +0000
Message-ID: <402608.rc2764816608@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2747785076@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2747785076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2764816608
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "pycryptotools" ];
> +
> +  meta = {
> +    changelog = "https://pypi.org/project/pycryptotools/#history";
> +    description = "Python library for Crypto coins signatures and transactions";
> +    homepage = "https://pypi.org/project/pycryptotools/";

There is no repo available for this lib
