From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Mon, 12 Feb 2024 16:22:21 +0000
Message-ID: <285561.rc1486440584@nixpkgs.nixlore.dev>
In-Reply-To: <285561.patch.64cb577ff11c@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.patch.64cb577ff11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1486440584
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7158,6 +7162,7 @@ self: super: with self; {
>    mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };
>    mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix { };
>    mkdocs-minify-plugin = callPackage ../development/python-modules/mkdocs-minify-plugin { };
> +  mkdocs-plugins = callPackage ../development/python-modules/mkdocs-plugins { };

```suggestion
  neoteroi-mkdocs = callPackage ../development/python-modules/neoteroi-mkdocs { };
```
