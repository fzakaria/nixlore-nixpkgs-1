From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Thu, 08 Aug 2024 15:52:23 +0000
Message-ID: <331359.rc1709815508@nixpkgs.nixlore.dev>
In-Reply-To: <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev> <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1709815508
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "tests/test_fixtures.py"
> +    "tests/test_integration.py"
> +  ];
> +  pythonImportsCheck = [ "pytest_docker" ];
> +
> +  meta = {
> +    description = "Simple pytest fixtures for Docker and Docker Compose based tests";
> +    homepage = "https://pypi.org/project/pytest-docker/";

```suggestion
    homepage = "https://github.com/avast/pytest-docker";
```
