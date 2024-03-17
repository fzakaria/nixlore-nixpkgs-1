From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 00:27:14 +0000
Message-ID: <296461.rc1527377627@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.14d5b95cf6e4@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.14d5b95cf6e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527377627
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda-package-handling/default.nix b/pkgs/development/python-modules/conda-package-handling/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-WeGfmT6lLwcwhheLBPMFcVMudY+zPsvTuXuOsiEAorQ=";
> +  };
> +  pyproject = true;
> +  buildInputs = [ setuptools ];
> +  propagatedBuildInputs = [ conda-package-streaming ];
> +
> +  # no tests
> +  doCheck = false;

`pythonImportsCheck`?
