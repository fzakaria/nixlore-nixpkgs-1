From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] PHP 8.2 and 8.3 fixes for libxml2 2.13
Date: Sat, 27 Jul 2024 00:11:37 +0000
Message-ID: <330299.c2253666604@nixpkgs.nixlore.dev>
In-Reply-To: <330299@nixpkgs.nixlore.dev>
References: <330299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330299#issuecomment-2253666604
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330299` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- qcachegrind

  22 packages failed to build:

- n98-magerun
- php81
- php81Extensions.soap
- php81Extensions.soap.dev
- php81Packages.castor
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-codesniffer
- php81Packages.php-cs-fixer
- php81Packages.php-parallel-lint
- php81Packages.phpinsights
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psalm
- php81Packages.psysh
- snipe-it

  108 packages built:

- adminer
- adminerevo
- php (apacheHttpdPackages.php)
- composer-require-checker
- davis
- engelsystem
- firefly-iii
- flarum
- frankenphp
- freshrss
- grocy
- icingaweb2
- laravel
- matomo
- matomo-beta
- matomo_5
- movim
- n98-magerun2
- nagios
- nextcloud-news-updater
- nextcloud-news-updater.dist
- nominatim
- paratest
- pdepend
- pest
- phel
- phoronix-test-suite
- php81Packages.box (php82Packages.box ,php83Packages.box)
- php82Extensions.dom
- php82Extensions.dom.dev
- php82Extensions.simplexml
- php82Extensions.simplexml.dev
- php82Extensions.soap
- php82Extensions.soap.dev
- php82Extensions.xml
- php82Extensions.xml.dev
- php82Extensions.xmlreader
- php82Extensions.xmlreader.dev
- php82Extensions.xmlwriter
- php82Extensions.xmlwriter.dev
- php82Extensions.xsl
- php82Extensions.xsl.dev
- php82Extensions.zend_test
- php82Extensions.zend_test.dev
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83
- php83Extensions.dom
- php83Extensions.dom.dev
- php83Extensions.simplexml
- php83Extensions.simplexml.dev
- php83Extensions.soap
- php83Extensions.soap.dev
- php83Extensions.xml
- php83Extensions.xml.dev
- php83Extensions.xmlreader
- php83Extensions.xmlreader.dev
- php83Extensions.xmlwriter
- php83Extensions.xmlwriter.dev
- php83Extensions.xsl
- php83Extensions.xsl.dev
- php83Extensions.zend_test
- php83Extensions.zend_test.dev
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- roave-backward-compatibility-check
- robo
- rss-bridge-cli
- signaturepdf
- simplesamlphp
- vimPlugins.phpactor
- wp-cli
- yle-dl
- yle-dl.dist
