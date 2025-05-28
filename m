From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-output: init at 0.2.13
Date: Wed, 28 May 2025 23:54:59 +0000
Message-ID: <411825.rc2112940009@nixpkgs.nixlore.dev>
In-Reply-To: <411825.patch.6dd418b7dc62@nixpkgs.nixlore.dev>
References: <411825@nixpkgs.nixlore.dev> <411825.patch.6dd418b7dc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411825#discussion_r2112940009
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-output/default.nix b/pkgs/development/python-modules/colcon-output/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +  ];
> +
> +  meta = {
> +    description = "Extension for colcon-core to customize the output in various ways";
> +    homepage = "http://colcon.readthedocs.io/";

```suggestion
    homepage = "https://github.com/colcon/colcon-output";
```
