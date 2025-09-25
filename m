From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Thu, 25 Sep 2025 12:19:57 +0000
Message-ID: <402608.rc2378898242@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2372151709@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2372151709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2378898242
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "pycryptotools" ];
> +
> +  meta = {
> +    changelog = "https://pypi.org/project/pycryptotools/#history";
> +    description = "Pycryptotools, Python library for Crypto coins signatures and transactions";

> `meta.description` must not start with the package name.
