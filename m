From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] build-support/php: set `COMPOSER_ROOT_VERSION` environment variable
Date: Sat, 24 Feb 2024 11:00:27 +0000
Message-ID: <285828.r1899399644@nixpkgs.nixlore.dev>
In-Reply-To: <285828@nixpkgs.nixlore.dev>
References: <285828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285828#pullrequestreview-1899399644
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few new build failures but they do not seems to be caused by the manipulation of `COMPOSER_ROOT_VERSION`.

Result of `nixpkgs-review pr 285828` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- php81Packages.php-cs-fixer
- php81Packages.phpmd
- php81Packages.psalm
- php83Packages.deployer

  64 packages built:

- adminer
- bookstack
- composer-require-checker
- librenms
- movim
- n98-magerun
- n98-magerun2
- paratest
- pdepend
- pest
- phel
- php81Packages.box (php82Packages.box ,php83Packages.box)
- php81Packages.castor
- php81Packages.composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-codesniffer
- php81Packages.php-parallel-lint
- php81Packages.phpcbf
- php81Packages.phpcs
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.castor
- php82Packages.composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpcbf
- php82Packages.phpcs
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.castor
- php83Packages.composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpcbf
- php83Packages.phpcs
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- platformsh
- robo
- snipe-it
- vimPlugins.phpactor
