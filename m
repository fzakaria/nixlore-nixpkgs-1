From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylette: init at 4.0.0
Date: Tue, 18 Mar 2025 18:15:53 +0000
Message-ID: <373544.rc2001710423@nixpkgs.nixlore.dev>
In-Reply-To: <373544.patch.8afffefda814@nixpkgs.nixlore.dev>
References: <373544@nixpkgs.nixlore.dev> <373544.patch.8afffefda814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373544#discussion_r2001710423
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "Pylette"
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "numpy"
> +    "Pillow"

```suggestion
    "Pillow"
    "typer"
```
```
Checking runtime dependencies for pylette-4.0.0-py3-none-any.whl
       >   - typer<0.13.0,>=0.12.5 not satisfied by version 0.15.1
```
Did not check whether it would still work.
