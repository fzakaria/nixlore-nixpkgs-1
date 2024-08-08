From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Thu, 08 Aug 2024 15:54:14 +0000
Message-ID: <331359.rc1709818701@nixpkgs.nixlore.dev>
In-Reply-To: <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev> <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1709818701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    # These tests require docker and docker compose to be available in path to create donctainers
> +    "tests/test_fixtures.py"
> +    "tests/test_integration.py"
> +  ];
> +  pythonImportsCheck = [ "pytest_docker" ];
> +
> +  meta = {
> +    description = "Simple pytest fixtures for Docker and Docker Compose based tests";

```suggestion
    changelog = "https://github.com/avast/pytest-docker/blob/v${version}/CHANGELOG.md";
    description = "Simple pytest fixtures for Docker and Docker Compose based tests";
```
