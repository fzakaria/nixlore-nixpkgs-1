From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openfga-sdk: init at 0.9.1
Date: Sun, 23 Mar 2025 10:41:26 +0000
Message-ID: <391096.rc2009074009@nixpkgs.nixlore.dev>
In-Reply-To: <391096.patch.5840412fdf28@nixpkgs.nixlore.dev>
References: <391096@nixpkgs.nixlore.dev> <391096.patch.5840412fdf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391096#discussion_r2009074009
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openfga-sdk/default.nix b/pkgs/development/python-modules/openfga-sdk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/openfga/python-sdk/blob/v${version}/CHANGELOG.md";
> +    description = "OpenFGA SDK for Python";
> +    homepage = "https://github.com/openfga/python-sdk";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

New packages must have a maintainer. Please add yourself to maintainer-list.nix :)
