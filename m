From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: umap
Date: Tue, 24 Dec 2024 23:36:38 +0000
Message-ID: <368025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368025
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The module should allow for hosting a [uMap](https://umap-project.org/) instance. There is currently an open issue for packaging uMap (https://github.com/NixOS/nixpkgs/issues/368024), which this issue depends on.

The service requires a postgres database with the [postgis extension](https://postgis.net/) (which is [already packaged in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/sql/postgresql/ext/postgis.nix#L148)).

## Notify maintainers

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368025
