From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.crossandra: init at 2.2.1
Date: Fri, 31 May 2024 21:37:42 +0000
Message-ID: <315973.rc1622971997@nixpkgs.nixlore.dev>
In-Reply-To: <315973.patch.c4b46f7c5445@nixpkgs.nixlore.dev>
References: <315973@nixpkgs.nixlore.dev> <315973.patch.c4b46f7c5445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315973#discussion_r1622971997
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crossandra/default.nix b/pkgs/development/python-modules/crossandra/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  result,
> +  mypy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "crossandra";
> +  version = "2.2.1";
> +  format = "pyproject";

```suggestion
  format = "pyproject";
```
```suggestion
  pyproject = true;
```
