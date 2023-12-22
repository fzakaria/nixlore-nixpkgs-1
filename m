From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 19:14:59 +0000
Message-ID: <276112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This fixes evaluation of various attributes with `allowAliases = false`, sometimes by removing them if they shouldn't exist at all with `allowAliases = false`:

- chia
- chia-dev-tools
- chia-plotter
- dotnet-sdk_2
- dotnet-sdk_3
- dotnet-sdk_5
- gofumpt
- gruvbox-plus-icons
- mod_wsgi
- nextcloud25
- nextcloud25Packages
- nix-repl
- teams
- wtk

## Things done

- Tested evaluation of these attributes with `nix-instantiate --eval --arg config '{ allowAliases = false; }' -A <attr>`. They either don't exist or succeed

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276112
base-commit: 66bda599f409f9834c6fd6abc602e452a5c16b61
