From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] git: 2.49.0 -> 2.50.0 + add self as maintainer
Date: Tue, 17 Jun 2025 12:00:42 +0000
Message-ID: <417515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417515
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also removes adding one of the Bash Git completion scripts in the postInstall phase, as it's now set up automatically by the upstream installer.

I've also added myself as a maintainer, as I'm keen to keep Git up-to-date, and I'm running CI testing of the latest Git branches on Nix at https://github.com/me-and/nix-git-ci

I don't think there's anything worthy of inclusion in the Git release note; the upstream release notes are at https://git.kernel.org/pub/scm/git/git.git/tree/Documentation/RelNotes/2.50.0.adoc?id=f1ca98f609f9a730b9accf24e5558a10a0b41b6c

## Things done

- Built `git` on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested on x86_64-linux:
  - [x] NixOS test `nixosTests.buildbot`
  - [x] Nix tests `tests.fetchgit`
- [x] Tested basic functionality of `gitMinimal`'s `/bin/git`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417515
base-commit: 37be7d819b5c5f19760efc19d85cf553595357bc
