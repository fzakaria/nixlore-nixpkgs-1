From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 14 Dec 2024 19:12:22 +0000
Message-ID: <365111.rc1885360909@nixpkgs.nixlore.dev>
In-Reply-To: <365111.rc1885007760@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.rc1885007760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1885360909
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  pythonImportsCheck = [ "multivolumefile" ];
> +
> +  doCheck = true;

Getting this when trying to run native checks:

```
error: some outputs of '/nix/store/dbybz5crs22r5k71kwyi8ccn75mkmf33-python3.12-multivolumefile-0.2.3.drv' are not valid, so checking is not possible
```
