From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.rexml: 3.3.6 -> 3.3.9
Date: Tue, 03 Dec 2024 18:32:37 +0000
Message-ID: <361513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361513
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-49761 (only impacts Ruby 3.1).

Changes:
https://github.com/ruby/rexml/releases/tag/v3.3.9
https://github.com/ruby/rexml/releases/tag/v3.3.8
https://github.com/ruby/rexml/releases/tag/v3.3.7

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361513`

---
### `x86_64-linux`

  :white_check_mark: 196 packages built:

- rubocop
- rubyPackages.cocoapods-dependencies
- rubyPackages.github-pages
- rubyPackages.jekyll
- rubyPackages.jekyll-archives
- rubyPackages.jekyll-avatar
- rubyPackages.jekyll-commonmark-ghpages
- rubyPackages.jekyll-compose
- rubyPackages.jekyll-default-layout
- rubyPackages.jekyll-favicon
- rubyPackages.jekyll-feed
- rubyPackages.jekyll-github-metadata
- rubyPackages.jekyll-include-cache
- rubyPackages.jekyll-mentions
- rubyPackages.jekyll-optional-front-matter
- rubyPackages.jekyll-readme-index
- rubyPackages.jekyll-redirect-from
- rubyPackages.jekyll-relative-links
- rubyPackages.jekyll-remote-theme
- rubyPackages.jekyll-seo-tag
- rubyPackages.jekyll-sitemap
- rubyPackages.jekyll-spaceship
- rubyPackages.jekyll-theme-architect
- rubyPackages.jekyll-theme-cayman
- rubyPackages.jekyll-theme-dinky
- rubyPackages.jekyll-theme-hacker
- rubyPackages.jekyll-theme-leap-day
- rubyPackages.jekyll-theme-merlot
- rubyPackages.jekyll-theme-midnight
- rubyPackages.jekyll-theme-minimal
- rubyPackages.jekyll-theme-modernist
- rubyPackages.jekyll-theme-primer
- rubyPackages.jekyll-theme-slate
- rubyPackages.jekyll-theme-tactile
- rubyPackages.jekyll-theme-time-machine
- rubyPackages.jekyll-titles-from-headings
- rubyPackages.jekyll-webmention_io
- rubyPackages.jemoji
- rubyPackages.kramdown
- rubyPackages.kramdown-parser-gfm
- rubyPackages.kramdown-rfc2629
- rubyPackages.minima
- rubyPackages.rexml
- rubyPackages.rubocop-performance
- rubyPackages.ruby-graphviz
- rubyPackages.solargraph
- rubyPackages.standard
- rubyPackages.standard-custom
- rubyPackages.standard-performance
- rubyPackages_3_1.cocoapods-dependencies
- rubyPackages_3_1.github-pages
- rubyPackages_3_1.jekyll
- rubyPackages_3_1.jekyll-archives
- rubyPackages_3_1.jekyll-avatar
- rubyPackages_3_1.jekyll-commonmark-ghpages
- rubyPackages_3_1.jekyll-compose
- rubyPackages_3_1.jekyll-default-layout
- rubyPackages_3_1.jekyll-favicon
- rubyPackages_3_1.jekyll-feed
- rubyPackages_3_1.jekyll-github-metadata
- rubyPackages_3_1.jekyll-include-cache
- rubyPackages_3_1.jekyll-mentions
- rubyPackages_3_1.jekyll-optional-front-matter
- rubyPackages_3_1.jekyll-readme-index
- rubyPackages_3_1.jekyll-redirect-from
- rubyPackages_3_1.jekyll-relative-links
- rubyPackages_3_1.jekyll-remote-theme
- rubyPackages_3_1.jekyll-seo-tag
- rubyPackages_3_1.jekyll-sitemap
- rubyPackages_3_1.jekyll-spaceship
- rubyPackages_3_1.jekyll-theme-architect
- rubyPackages_3_1.jekyll-theme-cayman
- rubyPackages_3_1.jekyll-theme-dinky
- rubyPackages_3_1.jekyll-theme-hacker
- rubyPackages_3_1.jekyll-theme-leap-day
- rubyPackages_3_1.jekyll-theme-merlot
- rubyPackages_3_1.jekyll-theme-midnight
- rubyPackages_3_1.jekyll-theme-minimal
- rubyPackages_3_1.jekyll-theme-modernist
- rubyPackages_3_1.jekyll-theme-primer
- rubyPackages_3_1.jekyll-theme-slate
- rubyPackages_3_1.jekyll-theme-tactile
- rubyPackages_3_1.jekyll-theme-time-machine
- rubyPackages_3_1.jekyll-titles-from-headings
- rubyPackages_3_1.jekyll-webmention_io
- rubyPackages_3_1.jemoji
- rubyPackages_3_1.kramdown
- rubyPackages_3_1.kramdown-parser-gfm
- rubyPackages_3_1.kramdown-rfc2629
- rubyPackages_3_1.minima
- rubyPackages_3_1.rexml
- rubyPackages_3_1.rubocop
- rubyPackages_3_1.rubocop-performance
- rubyPackages_3_1.ruby-graphviz
- rubyPackages_3_1.solargraph
- rubyPackages_3_1.standard
- rubyPackages_3_1.standard-custom
- rubyPackages_3_1.standard-performance
- rubyPackages_3_2.cocoapods-dependencies
- rubyPackages_3_2.github-pages
- rubyPackages_3_2.jekyll
- rubyPackages_3_2.jekyll-archives
- rubyPackages_3_2.jekyll-avatar
- rubyPackages_3_2.jekyll-commonmark-ghpages
- rubyPackages_3_2.jekyll-compose
- rubyPackages_3_2.jekyll-default-layout
- rubyPackages_3_2.jekyll-favicon
- rubyPackages_3_2.jekyll-feed
- rubyPackages_3_2.jekyll-github-metadata
- rubyPackages_3_2.jekyll-include-cache
- rubyPackages_3_2.jekyll-mentions
- rubyPackages_3_2.jekyll-optional-front-matter
- rubyPackages_3_2.jekyll-readme-index
- rubyPackages_3_2.jekyll-redirect-from
- rubyPackages_3_2.jekyll-relative-links
- rubyPackages_3_2.jekyll-remote-theme
- rubyPackages_3_2.jekyll-seo-tag
- rubyPackages_3_2.jekyll-sitemap
- rubyPackages_3_2.jekyll-spaceship
- rubyPackages_3_2.jekyll-theme-architect
- rubyPackages_3_2.jekyll-theme-cayman
- rubyPackages_3_2.jekyll-theme-dinky
- rubyPackages_3_2.jekyll-theme-hacker
- rubyPackages_3_2.jekyll-theme-leap-day
- rubyPackages_3_2.jekyll-theme-merlot
- rubyPackages_3_2.jekyll-theme-midnight
- rubyPackages_3_2.jekyll-theme-minimal
- rubyPackages_3_2.jekyll-theme-modernist
- rubyPackages_3_2.jekyll-theme-primer
- rubyPackages_3_2.jekyll-theme-slate
- rubyPackages_3_2.jekyll-theme-tactile
- rubyPackages_3_2.jekyll-theme-time-machine
- rubyPackages_3_2.jekyll-titles-from-headings
- rubyPackages_3_2.jekyll-webmention_io
- rubyPackages_3_2.jemoji
- rubyPackages_3_2.kramdown
- rubyPackages_3_2.kramdown-parser-gfm
- rubyPackages_3_2.kramdown-rfc2629
- rubyPackages_3_2.minima
- rubyPackages_3_2.rexml
- rubyPackages_3_2.rubocop
- rubyPackages_3_2.rubocop-performance
- rubyPackages_3_2.ruby-graphviz
- rubyPackages_3_2.solargraph
- rubyPackages_3_2.standard
- rubyPackages_3_2.standard-custom
- rubyPackages_3_2.standard-performance
- rubyPackages_3_4.cocoapods-dependencies
- rubyPackages_3_4.github-pages
- rubyPackages_3_4.jekyll
- rubyPackages_3_4.jekyll-archives
- rubyPackages_3_4.jekyll-avatar
- rubyPackages_3_4.jekyll-commonmark-ghpages
- rubyPackages_3_4.jekyll-compose
- rubyPackages_3_4.jekyll-default-layout
- rubyPackages_3_4.jekyll-favicon
- rubyPackages_3_4.jekyll-feed
- rubyPackages_3_4.jekyll-github-metadata
- rubyPackages_3_4.jekyll-include-cache
- rubyPackages_3_4.jekyll-mentions
- rubyPackages_3_4.jekyll-optional-front-matter
- rubyPackages_3_4.jekyll-readme-index
- rubyPackages_3_4.jekyll-redirect-from
- rubyPackages_3_4.jekyll-relative-links
- rubyPackages_3_4.jekyll-remote-theme
- rubyPackages_3_4.jekyll-seo-tag
- rubyPackages_3_4.jekyll-sitemap
- rubyPackages_3_4.jekyll-spaceship
- rubyPackages_3_4.jekyll-theme-architect
- rubyPackages_3_4.jekyll-theme-cayman
- rubyPackages_3_4.jekyll-theme-dinky
- rubyPackages_3_4.jekyll-theme-hacker
- rubyPackages_3_4.jekyll-theme-leap-day
- rubyPackages_3_4.jekyll-theme-merlot
- rubyPackages_3_4.jekyll-theme-midnight
- rubyPackages_3_4.jekyll-theme-minimal
- rubyPackages_3_4.jekyll-theme-modernist
- rubyPackages_3_4.jekyll-theme-primer
- rubyPackages_3_4.jekyll-theme-slate
- rubyPackages_3_4.jekyll-theme-tactile
- rubyPackages_3_4.jekyll-theme-time-machine
- rubyPackages_3_4.jekyll-titles-from-headings
- rubyPackages_3_4.jekyll-webmention_io
- rubyPackages_3_4.jemoji
- rubyPackages_3_4.kramdown
- rubyPackages_3_4.kramdown-parser-gfm
- rubyPackages_3_4.kramdown-rfc2629
- rubyPackages_3_4.minima
- rubyPackages_3_4.rexml
- rubyPackages_3_4.rubocop
- rubyPackages_3_4.rubocop-performance
- rubyPackages_3_4.ruby-graphviz
- rubyPackages_3_4.solargraph
- rubyPackages_3_4.standard
- rubyPackages_3_4.standard-custom
- rubyPackages_3_4.standard-performance

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361513
base-commit: 1cfd028b3e5dcc3add30b43f3db0b20c656d928f
