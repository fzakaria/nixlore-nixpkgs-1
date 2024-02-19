From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Mon, 19 Feb 2024 12:06:56 +0000
Message-ID: <287864.rc1494450523@nixpkgs.nixlore.dev>
In-Reply-To: <287864.rc1494382265@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.rc1494382265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1494450523
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-mll2NePB7fthzltLOk6D9BgaDpH6GaW4psqcGun/0qM=";
> +  };
> +  pythonImportsCheck = [
> +    "import_expression"
> +    "import_expression._codec"
> +  ];
> +  propagatedBuildInputs = [ astunparse ];
> +  nativeCheckInputs = [ pytest pytest-cov ];

Will do, thank you.
