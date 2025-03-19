From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datasets: 3.2.0 -> 3.4.1
Date: Wed, 19 Mar 2025 23:35:50 +0000
Message-ID: <391372.rc2004477237@nixpkgs.nixlore.dev>
In-Reply-To: <391372.patch.a50eb58f287c@nixpkgs.nixlore.dev>
References: <391372@nixpkgs.nixlore.dev> <391372.patch.a50eb58f287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391372#discussion_r2004477237
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
> @@ -21,24 +21,18 @@
>  
>  buildPythonPackage rec {
>    pname = "datasets";
> -  version = "3.2.0";
> +  version = "3.4.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```

And configure `build-system` instead.
