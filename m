From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint-odoo: init at 9.3.3
Date: Sun, 01 Dec 2024 18:16:32 +0000
Message-ID: <295564.rc1864973482@nixpkgs.nixlore.dev>
In-Reply-To: <295564.patch.d05ab5da322f@nixpkgs.nixlore.dev>
References: <295564@nixpkgs.nixlore.dev> <295564.patch.d05ab5da322f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295564#discussion_r1864973482
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-odoo/default.nix b/pkgs/development/python-modules/pylint-odoo/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pylint-plugin-utils
> +    validators
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pylint_odoo"
> +  ];
> +

Please enable the tests.
