From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 17:01:20 +0000
Message-ID: <325541.rc1736730561@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735466211@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735466211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1736730561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicumessageformat/default.nix b/pkgs/development/python-modules/pyicumessageformat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "pyicumessageformat";
> +  version = "1.0.0";
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  src = fetchPypi {
> +    pname = "pyicumessageformat";
> +    inherit version;

`repo = pname` is accidental but the `pname` of a Python package is supposed to be exactly what it's called on PyPI (just normalized).
