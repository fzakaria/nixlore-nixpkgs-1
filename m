From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lack of reliable feedback channel for PRs
Date: Sun, 17 Nov 2024 00:33:29 +0000
Message-ID: <356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356607
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When PR is filed against a package, committers are expected to wait at least a week for maintainer feedback (
https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md?plain=1#L20). However, it turns out that GitHub cannot or does not ensure that maintainers can always reliably comment on the PR. There are configurations where even with access to a GitHub account, commenting on a PR is technically blocked. As far as I'm informed, this can even be configured by the PR author, so there is even the danger of users purposefully creating a PR that does not accept feedback by maintainers of affected packages.

## Steps To Reproduce

Steps to reproduce the behavior:

1. File a PR affecting a package
2. Use GitHub's facilities to prevent comments by maintainers
3. After one week, merge the PR according to the guidelines for maintainer involvement

## Expected behavior

Maintainers are always given a possibility to provide community-visible feedback on PRs affecting packages they maintain, possibly through additional channels (e.g. from their linked mail or matrix accounts).

## Screenshots

An example of a PR with unreliable commenting facilities: 
![Screenshot from 2024-11-17 01-07-04](https://github.com/user-attachments/assets/903a5e48-7adf-4ba3-91b8-9f1b4f718584)

## Additional context

This might be due to an incompatibility between GitHub's access controls and the `nixpkgs`-defined maintainer responsibilities.

## Metadata

Not applicable since it's a GitHub platform issue that is expected to apply independently from the local `nixpkgs` setup.

## Notify maintainers

@zimbatm @7c6f434c @fricklerhandwerk @FRidh

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356607
