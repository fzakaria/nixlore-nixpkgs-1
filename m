From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lib/test-driver: Prevent unnecessary rebuilds
Date: Fri, 14 Jun 2024 18:46:17 +0000
Message-ID: <319878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319878
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

E.g. when only Nix files change, see https://github.com/NixOS/nixpkgs/issues/301014

Ping @hertrste

## Things done

- [x] Successfully built `nix-build nixos/tests/simple.nix`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319878
base-commit: c80d01b53e8a0704b6bf4c371f0bd60f287931b4
