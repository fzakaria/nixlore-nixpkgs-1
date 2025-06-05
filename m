From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Thu, 05 Jun 2025 18:27:41 +0000
Message-ID: <414273.rc2129744639@nixpkgs.nixlore.dev>
In-Reply-To: <414273.patch.a2ae90d0c7ef@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.patch.a2ae90d0c7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2129744639
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fxrays/default.nix b/pkgs/development/python-modules/fxrays/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cython
> +  ];
> +
> +  pythonImportsCheck = [ "FXrays" ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    python -m FXrays.test

```suggestion
    ${python.interpreter} -m FXrays.test
```
