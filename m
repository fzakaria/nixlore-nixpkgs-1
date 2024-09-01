From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 16:17:31 +0000
Message-ID: <327446.rc1740156355@nixpkgs.nixlore.dev>
In-Reply-To: <327446@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1740156355
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qwt/default.nix b/pkgs/development/python-modules/qwt/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dependencies = [
> +    qtpy
> +  ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    # Not propagating this, to allow one to choose to either choose a pyqt /
> +    # pyside implementation
> +    pyqt6

I agree and that's also not in upstream's dependencies.
