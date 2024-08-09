From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Fri, 09 Aug 2024 09:20:32 +0000
Message-ID: <331359.rc1711123685@nixpkgs.nixlore.dev>
In-Reply-To: <331359.rc1709815968@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev> <331359.rc1709815968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1711123685
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    mypy
> +    pytest-mypy
> +    pytest-pycodestyle
> +    pytest-pylint
> +    requests
> +    types-requests
> +    types-setuptools
> +  ];

yes some tests fail when removed
