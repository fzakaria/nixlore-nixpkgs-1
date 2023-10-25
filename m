From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sqlite-migrate: init at version 0.1a2
Date: Wed, 25 Oct 2023 16:10:04 +0000
Message-ID: <263355.rc1372013037@nixpkgs.nixlore.dev>
In-Reply-To: <263355.rc1371987028@nixpkgs.nixlore.dev>
References: <263355@nixpkgs.nixlore.dev> <263355.rc1371987028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263355#discussion_r1372013037
X-GitHub-Login: aldoborrero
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

Oversight from my part, tests are passing correctly. So removing this line.
