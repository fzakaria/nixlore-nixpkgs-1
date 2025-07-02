From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyhealth: init at 1.1.6
Date: Wed, 02 Jul 2025 19:11:14 +0000
Message-ID: <402600.rc2180797306@nixpkgs.nixlore.dev>
In-Reply-To: <402600.patch.306920fa3983@nixpkgs.nixlore.dev>
References: <402600@nixpkgs.nixlore.dev> <402600.patch.306920fa3983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402600#discussion_r2180797306
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhealth/default.nix b/pkgs/development/python-modules/pyhealth/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  disabledTestPaths = [
> +    # try to download data:
> +    "pyhealth/unittests/test_datasets"
> +    "pyhealth/unittests/test_medcode.py"
> +  ];
> +
> +  # tries to write to $HOME
> +  #pythonImportsCheck = [

Oh yeah, thanks.
