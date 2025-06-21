From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.waymax: init at 0-unstable-2025-03-25
Date: Sat, 21 Jun 2025 01:46:06 +0000
Message-ID: <393155.rc2159816086@nixpkgs.nixlore.dev>
In-Reply-To: <393155.patch.1fbbad1fa6b2@nixpkgs.nixlore.dev>
References: <393155@nixpkgs.nixlore.dev> <393155.patch.1fbbad1fa6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393155#discussion_r2159816086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  disabledTestPaths = [
> +    # Disable visualization tests that require a GUI
> +    # waymax/visualization/viz_test.py Fatal Python error: Aborted
> +    "waymax/visualization/viz_test.py"
> +  ];
> +
> +  meta = {
> +    description = "A JAX-based simulator for autonomous driving research";

```suggestion
    description = "JAX-based simulator for autonomous driving research";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
