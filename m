From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytouchlinesl: init at 0.1.0
Date: Fri, 23 Aug 2024 14:54:10 +0000
Message-ID: <336794.rc1729108392@nixpkgs.nixlore.dev>
In-Reply-To: <336794.patch.606b49a30362@nixpkgs.nixlore.dev>
References: <336794@nixpkgs.nixlore.dev> <336794.patch.606b49a30362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336794#discussion_r1729108392
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytouchlinesl/default.nix b/pkgs/development/python-modules/pytouchlinesl/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +  ];
> +
> +  pythonImportsCheck = [ "pytouchlinesl" ];
> +
> +  passthru.updateScript = nix-update-script { };

I don't think this is needed for Python packages.
