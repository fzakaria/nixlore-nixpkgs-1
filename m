From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gaphor: 2.8.2 -> 2.26.0
Date: Fri, 16 Aug 2024 09:12:18 +0000
Message-ID: <316688.rc1719580354@nixpkgs.nixlore.dev>
In-Reply-To: <316688.patch.62f735b8e168@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev> <316688.patch.62f735b8e168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688#discussion_r1719580354
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "better-exceptions";
> +  version = "0.3.3";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
and add `build-system = [ setuptools ]`
