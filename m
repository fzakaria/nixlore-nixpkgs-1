From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Wed, 14 Aug 2024 21:23:10 +0000
Message-ID: <325901.rc1717569318@nixpkgs.nixlore.dev>
In-Reply-To: <325901.r2239219928@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev> <325901.r2239219928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1717569318
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, fetchFromGitHub
> +, pytestCheckHook
> +, python-dateutil
> +, regex
> +, requests
> +, setuptools
> +}:
> +buildPythonPackage rec {

Cosmetic:

```suggestion
}:

buildPythonPackage rec {
```
