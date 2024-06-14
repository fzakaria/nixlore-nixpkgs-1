From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Minor Nixpkgs doc improvements
Date: Fri, 14 Jun 2024 18:38:13 +0000
Message-ID: <319875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319875
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
- Insert the python interpreter table at build-time instead of eval-time (originally from https://github.com/NixOS/nixpkgs/pull/313408)
- Remove an unnecessary dir that doesn't have any files in it anymore for years
- Prevent unnecessary rebuilds (e.g. when only Nix files change), see https://github.com/NixOS/nixpkgs/issues/301014

## Things done
- [x] Built the manual successfully using `nix-build doc`
- [x] Checked that changing the Nix files doesn't cause a rebuild

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319875
base-commit: c80d01b53e8a0704b6bf4c371f0bd60f287931b4
