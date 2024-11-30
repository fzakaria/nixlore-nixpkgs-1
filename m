From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sonarr
Date: Sat, 30 Nov 2024 23:00:40 +0000
Message-ID: <360592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360592
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. attempt to upgrade your server to nixos 24.11
2. build `sonarr` package
3. see error that dotnet package is insecure

## Build log

requires an old version of dotnet (`6.x`) which has security vulnerabilities against it in nixpkgs so it  won't build without permitting those vunerabilities

## Additional context

can we upgrade to dotnet `8` which is LTS?

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

@fadenb @purcell @tie

and maybe @corngood, if my memory serves me correctly?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360592
