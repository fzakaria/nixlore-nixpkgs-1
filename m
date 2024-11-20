From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Helix as NixOS Module
Date: Wed, 20 Nov 2024 14:55:27 +0000
Message-ID: <357573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357573
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Several programs are available as a NixOS [default editor](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=defaultEditor), and I think it would be really neat to have a configuration option like `programs.helix.defaultEditor = true;`.

Using a NixOS Module would also make it possible to declaratively bundle LSPs or other optional dependencies directly with the editor, à la  `programs.neovim.withRuby`.

## Notify maintainers

- @danth
- @yusdacra
- @zowoq

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357573
