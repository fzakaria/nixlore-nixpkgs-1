From: "Huy-Ngo" <Huy-Ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayim: init at 1.1.0
Date: Fri, 15 Dec 2023 08:01:18 +0000
Message-ID: <274138.rc1427667339@nixpkgs.nixlore.dev>
In-Reply-To: <274138.rc1426803157@nixpkgs.nixlore.dev>
References: <274138@nixpkgs.nixlore.dev> <274138.rc1426803157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274138#discussion_r1427667339
X-GitHub-Login: Huy-Ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sqlite = [
> +      aiosqlite
> +    ];
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    coverage

Their pyproject.toml defines arguments for coverage for pytest. Is there a way to overwrite this?
