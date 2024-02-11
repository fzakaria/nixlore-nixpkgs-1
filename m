From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Sun, 11 Feb 2024 00:33:13 +0000
Message-ID: <287864.rc1485387621@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.8c85a5534086@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.8c85a5534086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1485387621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-BghqarO/pSixxHjmM9at8rOpkOMUQPZAGw8+oSsGWak=";
> +  };
> +  pythonImportsCheck = [
> +    "import_expression"
> +    "import_expression._codec"
> +  ];
> +  propagatedBuildInputs = [ astunparse ];
> +  doCheck = false;

There are tests: https://github.com/ioistired/import-expression-parser/blob/main/tests.py
Please run them.
