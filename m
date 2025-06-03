From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tree-sitter-sql: init at 0.3.8
Date: Tue, 03 Jun 2025 15:03:50 +0000
Message-ID: <413616.rc2124158734@nixpkgs.nixlore.dev>
In-Reply-To: <413616.patch.baec4b1cbfb9@nixpkgs.nixlore.dev>
References: <413616@nixpkgs.nixlore.dev> <413616.patch.baec4b1cbfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413616#discussion_r2124158734
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  fetchurl,
> +  setuptools,
> +  tree-sitter,
> +  cython,

```suggestion
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  
  # build-system
  setuptools,
  tree-sitter-sql,
  
  # optional dependencies
  tree-sitter,
```
