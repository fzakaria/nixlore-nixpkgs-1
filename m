From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pipenv-poetry-migrate: 0.5.11 -> 0.5.12
Date: Mon, 02 Dec 2024 09:58:38 +0000
Message-ID: <360820.c2511072913@nixpkgs.nixlore.dev>
In-Reply-To: <360820@nixpkgs.nixlore.dev>
References: <360820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360820#issuecomment-2511072913
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:white_check_mark: 4 packages built:

- python311Packages.pipenv-poetry-migrate
- python311Packages.pipenv-poetry-migrate.dist
- python312Packages.pipenv-poetry-migrate
- python312Packages.pipenv-poetry-migrate.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.pipenv-poetry-migrate.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/kz4ybr5gjhjizslfx398ks7mjq670vmy-nixpkgs’ do not contain ‘python311Packages.pipenv-poetry-migrate.dist-x86_64-linux’ attribute.

python311Packages.pipenv-poetry-migrate-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/kz4ybr5gjhjizslfx398ks7mjq670vmy-nixpkgs’ do not contain ‘python311Packages.pipenv-poetry-migrate-x86_64-linux’ attribute.

python312Packages.pipenv-poetry-migrate.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/kz4ybr5gjhjizslfx398ks7mjq670vmy-nixpkgs’ do not contain ‘python312Packages.pipenv-poetry-migrate.dist-x86_64-linux’ attribute.

python312Packages.pipenv-poetry-migrate-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/kz4ybr5gjhjizslfx398ks7mjq670vmy-nixpkgs’ do not contain ‘python312Packages.pipenv-poetry-migrate-x86_64-linux’ attribute.
