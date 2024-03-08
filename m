From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xdxf2html: init at 0.1.0
Date: Fri, 08 Mar 2024 01:37:54 +0000
Message-ID: <292351.rc1517057535@nixpkgs.nixlore.dev>
In-Reply-To: <292351.patch.75ab20038936@nixpkgs.nixlore.dev>
References: <292351@nixpkgs.nixlore.dev> <292351.patch.75ab20038936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292351#discussion_r1517057535
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdxf2html/default.nix b/pkgs/development/python-modules/xdxf2html/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  # no test
> +  doCheck = false;
> +

Please add `pythonImportsCheck` for simple tests.
