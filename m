From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.spacy: 3.6.1 -> 3.7.2
Date: Wed, 13 Dec 2023 23:31:59 +0000
Message-ID: <263210.rc1425991333@nixpkgs.nixlore.dev>
In-Reply-To: <263210.patch.2e54e0c0caae@nixpkgs.nixlore.dev>
References: <263210@nixpkgs.nixlore.dev> <263210.patch.2e54e0c0caae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263210#discussion_r1425991333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    isort
> +    mypy
> +    packaging
> +    pre-commit
> +    pydantic
> +    pytest
> +    requests
> +    ruff

The dev and lint dependencies should not be included here. Going to create a PR to fix that.
