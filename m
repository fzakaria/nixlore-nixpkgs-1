From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint-odoo: init at 9.3.3
Date: Thu, 20 Jun 2024 14:29:20 +0000
Message-ID: <295564.rc1647682228@nixpkgs.nixlore.dev>
In-Reply-To: <295564.patch.d05ab5da322f@nixpkgs.nixlore.dev>
References: <295564@nixpkgs.nixlore.dev> <295564.patch.d05ab5da322f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295564#discussion_r1647682228
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-odoo/default.nix b/pkgs/development/python-modules/pylint-odoo/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, validators
> +}:
> +buildPythonPackage rec {
> +  pname = "pylint-odoo";
> +  version = "9.0.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

python 3.8 is no longer part of nixpkgs
