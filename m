From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: biboumi: lacks compiler flags / libs for PostgreSQL support
Date: Sun, 15 Dec 2024 10:54:48 +0000
Message-ID: <365336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365336
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

https://doc.biboumi.louiz.org/install.html#choosing-the-dependencies

When trying to use PostgreSQL as a backend, I was given the error that `biboumi is not compiled with libpq.`

## Steps To Reproduce

Steps to reproduce the behavior:

1. Use `db_name` in cfg file

## Expected behavior

An overrideable `withPSQL` flag that adds `libpq` to the build. Adjacent, the ability to turns `sqlite` off if not in user.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@woffs

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365336
