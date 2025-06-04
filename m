From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Wed, 04 Jun 2025 05:06:26 +0000
Message-ID: <413747.rc2125647375@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.d6f9c4d2edb7@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.d6f9c4d2edb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2125647375
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal-api/default.nix b/pkgs/development/python-modules/nominal-api/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dependencies = [
> +    requests
> +    conjure-python-client
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "conjure-python-client"
> +  ];

can remove this once the api packages are updated
