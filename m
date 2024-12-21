From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: replace pythonImportCheck(s) with pythonImportsCheck
Date: Sat, 21 Dec 2024 15:02:46 +0000
Message-ID: <367120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367120
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Resurgence of #340809

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist

  :x: 2 packages failed to build:

- python311Packages.meep
- python311Packages.pycangjie

  :white_check_mark: 43 packages built:

- ibus-engines.cangjie
- litestar
- litestar.dist
- python311Packages.django-cms
- python311Packages.django-cms.dist
- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist
- python311Packages.django-json-widget
- python311Packages.django-json-widget.dist
- python311Packages.djangocms-admin-style
- python311Packages.djangocms-admin-style.dist
- python311Packages.djangocms-alias
- python311Packages.djangocms-alias.dist
- python311Packages.djangocms-text-ckeditor
- python311Packages.djangocms-text-ckeditor.dist
- python311Packages.picologging
- python311Packages.picologging.dist
- python311Packages.python-poppler
- python311Packages.python-poppler.dist
- python311Packages.qtile-bonsai
- python311Packages.qtile-bonsai.dist
- python312Packages.django-cms
- python312Packages.django-cms.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-json-widget
- python312Packages.django-json-widget.dist
- python312Packages.djangocms-admin-style
- python312Packages.djangocms-admin-style.dist
- python312Packages.djangocms-alias
- python312Packages.djangocms-alias.dist
- python312Packages.djangocms-text-ckeditor
- python312Packages.djangocms-text-ckeditor.dist
- python312Packages.meep
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.pycangjie
- python312Packages.python-poppler
- python312Packages.python-poppler.dist
- python312Packages.qtile-bonsai
- python312Packages.qtile-bonsai.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist

- Built on platform(s)
  - [ ] x86_64-linux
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/367120
base-commit: 4a68821f55e89e86d7431eea931142ae8b689fec
