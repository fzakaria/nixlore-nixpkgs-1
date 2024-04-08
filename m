From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 12:08:55 +0000
Message-ID: <299429.rc1555711967@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.a115f235ad87@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.a115f235ad87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555711967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplesqlite/default.nix b/pkgs/development/python-modules/simplesqlite/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, typepy
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "SimpleSQLite";
> +  version = "1.5.2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
