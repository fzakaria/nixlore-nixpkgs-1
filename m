From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinyarray: init at 1.2.4
Date: Thu, 25 Jul 2024 09:57:12 +0000
Message-ID: <329575.rc1691177281@nixpkgs.nixlore.dev>
In-Reply-To: <329575.rc1689383144@nixpkgs.nixlore.dev>
References: <329575@nixpkgs.nixlore.dev> <329575.rc1689383144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329575#discussion_r1691177281
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinyarray/default.nix b/pkgs/development/python-modules/tinyarray/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pytestCheckHook,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tinyarray";
> +  version = "1.2.4";
> +  format = "pyproject";

I guess you want to change it to `pyproject = true;`.
