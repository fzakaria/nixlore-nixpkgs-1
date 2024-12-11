From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bookstack: missing `package` option
Date: Wed, 11 Dec 2024 20:12:52 +0000
Message-ID: <364343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364343
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `bookstack` service module is missing the conventional `package` option, making it apparently impossible to override the package being used. This also makes it difficult to patch the package without doing so globally for the whole system (which is currently preventing me from adding a syntax highlighting option).

## Steps To Reproduce

Steps to reproduce the behavior:

N/A

## Expected behavior

Should have a `services.bookstack.package` option that allows overriding the package that is used, as is the case for most other service modules.

## Screenshots

N/A

## Additional context

N/A

## Metadata

Command is not working on the affected system, but this affects at least latest stable (24.11).

## Notify maintainers

@ymarkus

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364343
