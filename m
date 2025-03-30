From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.3 -> 8.4
Date: Sun, 30 Mar 2025 00:41:58 +0000
Message-ID: <394112.c2764316851@nixpkgs.nixlore.dev>
In-Reply-To: <394112@nixpkgs.nixlore.dev>
References: <394112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394112#issuecomment-2764316851
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394112`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/14150437135

---
### `x86_64-linux`

  :fast_forward: 4 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 59 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php)
- bookstack
- composer-require-checker
- davis
- engelsystem
- flarum
- frankenphp
- freshrss
- grocy
- icingaweb2
- invoiceplane
- kimai
- laravel
- libsForQt5.kcachegrind (plasma5Packages.kcachegrind)
- magento-cloud
- matomo
- movim
- n98-magerun2
- nagios
- nextcloud-news-updater
- nextcloud-news-updater.dist
- nominatim
- paratest
- part-db
- pdepend
- pest
- phel
- phoronix-test-suite
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- pretty-php
- qcachegrind
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- simplesamlphp
- vimPlugins.phpactor
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.php
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- windmill
- wp-cli
- yle-dl
- yle-dl.dist

---
### `aarch64-linux`

  :fast_forward: 4 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 59 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php)
- bookstack
- composer-require-checker
- davis
- engelsystem
- flarum
- frankenphp
- freshrss
- grocy
- icingaweb2
- invoiceplane
- kimai
- laravel
- libsForQt5.kcachegrind (plasma5Packages.kcachegrind)
- magento-cloud
- matomo
- movim
- n98-magerun2
- nagios
- nextcloud-news-updater
- nextcloud-news-updater.dist
- nominatim
- paratest
- part-db
- pdepend
- pest
- phel
- phoronix-test-suite
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- pretty-php
- qcachegrind
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- simplesamlphp
- vimPlugins.phpactor
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.php
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- windmill
- wp-cli
- yle-dl
- yle-dl.dist

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- qcachegrind

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 1 package failed to build:

- invoiceplane

  :white_check_mark: 41 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php)
- composer-require-checker
- davis
- engelsystem
- flarum
- frankenphp
- freshrss
- grocy
- icingaweb2
- kimai
- laravel
- magento-cloud
- matomo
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
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- pretty-php
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- simplesamlphp
- vimPlugins.phpactor
- wp-cli
- yle-dl
- yle-dl.dist

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- qcachegrind

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 42 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php)
- composer-require-checker
- davis
- engelsystem
- flarum
- frankenphp
- freshrss
- grocy
- icingaweb2
- invoiceplane
- kimai
- laravel
- magento-cloud
- matomo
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
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- pretty-php
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- simplesamlphp
- vimPlugins.phpactor
- wp-cli
- yle-dl
- yle-dl.dist
