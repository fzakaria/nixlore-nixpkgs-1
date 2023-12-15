From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-by-name: Cancel on merge conflicts
Date: Fri, 15 Dec 2023 17:58:14 +0000
Message-ID: <274507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274507
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Currently the `pkgs/by-name` CI check fails with a red cross when there's a merge conflict. This PR makes check be _canceled_ in such a case instead. Originally I didn't think this was possible, but after tinkering a bit I figured it out.

This means that the check won't be highlighted in red anymore. Furthermore it makes it possible to list actual `pkgs/by-name` check failures by going to https://github.com/NixOS/nixpkgs/actions/workflows/check-by-name.yml?query=is%3Afailure.

## Things done

- [x] Tested: https://github.com/tweag/nixpkgs/pull/79

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/274507
base-commit: d17c5a31dc5bba829599ac044b5903f5e21f36fd
