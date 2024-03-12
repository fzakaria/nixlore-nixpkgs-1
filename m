From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Tue, 12 Mar 2024 16:40:30 +0000
Message-ID: <294793.rc1521799893@nixpkgs.nixlore.dev>
In-Reply-To: <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev> <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#discussion_r1521799893
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, docutils
> +, black
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "marimo";
> +  version = "0.3.2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
this is now the preferred way of doing this
