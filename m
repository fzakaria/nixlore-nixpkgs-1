From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sqlite-migrate: init at version 0.1a2
Date: Wed, 25 Oct 2023 15:49:31 +0000
Message-ID: <263355.rc1371987028@nixpkgs.nixlore.dev>
In-Reply-To: <263355.patch.b19edaec41ea@nixpkgs.nixlore.dev>
References: <263355@nixpkgs.nixlore.dev> <263355.patch.b19edaec41ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263355#discussion_r1371987028
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-migrate/default.nix b/pkgs/development/python-modules/sqlite-migrate/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [
> +    sqlite-utils
> +  ];
> +
> +  doCheck = false;

Maybe you could add a small comment, explaining why tests were disabled?

Also, I'm wondering if the `pytestCheckHook` is needed if we're not going to check the package anyway.
