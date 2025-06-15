From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider moving php8XPackages to by-name
Date: Sun, 15 Jun 2025 09:18:44 +0000
Message-ID: <416911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416911
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should consider moving most if not all php8{1-4}Packages to by-name as
these are functionally the same and are CLI tools:

- [ ] box
- [ ] castor
- [ ] composer
- [ ] cyclonedx-php-composer
- [x] deployer https://github.com/NixOS/nixpkgs/pull/441015
- [ ] grumphp
- [ ] phan
- [ ] phing
- [ ] phive
- [ ] php-codesniffer
- [ ] php-cs-fixer
- [ ] php-parallel-lint
- [ ] phpinsights
- [ ] phpmd
- [ ] phpspy
- [ ] phpstan
- [ ] psalm
- [x] psysh https://github.com/NixOS/nixpkgs/pull/440408

# Motivation
We already maintain many php CLI tools which have only one version, function in the same context as the above package and are only available as by name package.

Notable examples phpunit, paratest, phpdocumentor, phel, pest.

@NixOS/php what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416911
