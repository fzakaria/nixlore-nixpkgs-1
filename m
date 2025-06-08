From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Sun, 08 Jun 2025 05:36:10 +0000
Message-ID: <405037.rc2134426936@nixpkgs.nixlore.dev>
In-Reply-To: <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2134426936
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      [ ]
> +      ++ lib.optionals (python.pythonOlder "3.10") [ "tests/test_orunion.py" ]
> +      ++ lib.optionals (python.pythonOlder "3.12") [ "tests/test_typealias.py" ];
> +
> +    pythonImportsCheck = [ "typedload" ];
> +  };
> +in
> +typedload

Why the `let pkg = ...; in pkg` structure?
