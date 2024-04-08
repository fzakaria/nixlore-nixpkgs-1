From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pybibget: init at 0.1.0
Date: Mon, 08 Apr 2024 15:29:25 +0000
Message-ID: <300039.rc1556043559@nixpkgs.nixlore.dev>
In-Reply-To: <300039.patch.0f285b40021e@nixpkgs.nixlore.dev>
References: <300039@nixpkgs.nixlore.dev> <300039.patch.0f285b40021e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300039#discussion_r1556043559
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pybibget/package.nix b/pkgs/by-name/py/pybibget/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  # Assuming you have tests and they can be run by pytest
> +  # If not, you might want to set `doCheck = false;`
> +  # or adjust the checkPhase to properly run the package's tests.
> +  doCheck = false;
> +  #checkInputs = [ pytestCheckHook ];
> +  #pythonImportsCheck = [ "pybibget" ];

These comments can be cleaned up a bit, if we're disabling checks, just add a comment explaining why
