From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 15:28:02 +0000
Message-ID: <349472.rc1807386571@nixpkgs.nixlore.dev>
In-Reply-To: <349472.patch.3add64b034f7@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.patch.3add64b034f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807386571
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sotabenchapi/default.nix b/pkgs/development/python-modules/sotabenchapi/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +let
> +  version = "0.0.16";
> +  pname = "sotabenchapi";
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
