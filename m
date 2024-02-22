From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Thu, 22 Feb 2024 20:32:41 +0000
Message-ID: <287864.rc1499902699@nixpkgs.nixlore.dev>
In-Reply-To: <287864.rc1499879488@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.rc1499879488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1499902699
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pythonImportsCheck = [
> +    "import_expression"
> +    "import_expression._codec"
> +  ];
> +  propagatedBuildInputs = [ astunparse ];
> +  nativeBuildInputs = [ setuptools ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pytestFlagsArray = [ "tests.py" ];

I'll move the variables in the order presented here but it looks rather ugly having 3 lines for one package versus one line.
