From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 21:22:47 +0000
Message-ID: <289865.rc1496530810@nixpkgs.nixlore.dev>
In-Reply-To: <289865.rc1496518448@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.rc1496518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496530810
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  buildInputs = [
> +    pytest
> +  ];
> +
> +  pythonImportsCheck = [ "pytest_notebook" ];
> +
> +  nativeCheckInputs = [
> +    black

Black is needed for https://github.com/chrisjsewell/pytest-notebook/blob/v0.10.0/tests/test_postprocessors/test_blacken_code.py.
