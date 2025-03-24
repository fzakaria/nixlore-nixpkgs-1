From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Backport 392813 to release 24.11
Date: Mon, 24 Mar 2025 22:01:51 +0000
Message-ID: <392877.c2749499648@nixpkgs.nixlore.dev>
In-Reply-To: <392877@nixpkgs.nixlore.dev>
References: <392877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392877#issuecomment-2749499648
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392877`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- php81Packages.php-cs-fixer
- php81Packages.phpinsights
- php81Packages.psalm
- php84Packages.php-cs-fixer

  :x: 15 packages failed to build:

- composer-require-checker
- n98-magerun2
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.castor
- php81Packages.php-codesniffer
- php82Packages.castor
- php82Packages.php-codesniffer
- php83Packages.castor
- php83Packages.php-codesniffer
- php84Packages.castor
- php84Packages.php-codesniffer
- phpactor
- phpunit
- snipe-it
- vimPlugins.phpactor

  :white_check_mark: 76 packages built:

- adminer
- bookstack
- davis
- firefly-iii
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- librenms
- movim
- n98-magerun
- paratest
- pdepend
- pest
- phel
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpdocumentor
- pixelfed
- roave-backward-compatibility-check
- robo
- simplesamlphp

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- php81Packages.php-cs-fixer
- php81Packages.phpinsights
- php81Packages.psalm
- php84Packages.php-cs-fixer

  :x: 15 packages failed to build:

- composer-require-checker
- n98-magerun2
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.castor
- php81Packages.php-codesniffer
- php82Packages.castor
- php82Packages.php-codesniffer
- php83Packages.castor
- php83Packages.php-codesniffer
- php84Packages.castor
- php84Packages.php-codesniffer
- phpactor
- phpunit
- snipe-it
- vimPlugins.phpactor

  :white_check_mark: 76 packages built:

- adminer
- bookstack
- davis
- firefly-iii
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- librenms
- movim
- n98-magerun
- paratest
- pdepend
- pest
- phel
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpdocumentor
- pixelfed
- roave-backward-compatibility-check
- robo
- simplesamlphp

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- php81Packages.php-cs-fixer
- php81Packages.phpinsights
- php81Packages.psalm
- php84Packages.php-cs-fixer

  :x: 15 packages failed to build:

- composer-require-checker
- n98-magerun2
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.castor
- php81Packages.php-codesniffer
- php82Packages.castor
- php82Packages.php-codesniffer
- php83Packages.castor
- php83Packages.php-codesniffer
- php84Packages.castor
- php84Packages.php-codesniffer
- phpactor
- phpunit
- snipe-it
- vimPlugins.phpactor

  :white_check_mark: 73 packages built:

- adminer
- davis
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- movim
- n98-magerun
- paratest
- pdepend
- pest
- phel
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpdocumentor
- pixelfed
- roave-backward-compatibility-check
- robo
- simplesamlphp

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- php81Packages.php-cs-fixer
- php81Packages.phpinsights
- php81Packages.psalm
- php84Packages.php-cs-fixer

  :x: 15 packages failed to build:

- composer-require-checker
- n98-magerun2
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.castor
- php81Packages.php-codesniffer
- php82Packages.castor
- php82Packages.php-codesniffer
- php83Packages.castor
- php83Packages.php-codesniffer
- php84Packages.castor
- php84Packages.php-codesniffer
- phpactor
- phpunit
- snipe-it
- vimPlugins.phpactor

  :white_check_mark: 73 packages built:

- adminer
- davis
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- movim
- n98-magerun
- paratest
- pdepend
- pest
- phel
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpdocumentor
- pixelfed
- roave-backward-compatibility-check
- robo
- simplesamlphp
