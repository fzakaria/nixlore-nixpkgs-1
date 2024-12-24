From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Tue, 24 Dec 2024 16:51:01 +0000
Message-ID: <312884.rc1896872361@nixpkgs.nixlore.dev>
In-Reply-To: <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev> <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1896872361
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connectorx/default.nix b/pkgs/development/python-modules/connectorx/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    openssl # needed for openssl-sys
> +  ];
> +
> +  pythonImportsCheck = [ "connectorx" ];
> +
> +  meta = {
> +    description =
> +      "Fastest library to load data from DB to DataFrames in Rust and Python";

```suggestion
    description = "Fastest library to load data from DB to DataFrames in Rust and Python";
```
