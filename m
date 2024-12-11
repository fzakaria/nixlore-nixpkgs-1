From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bookstack: Article titles ending with ".js" result in a 404 error
Date: Wed, 11 Dec 2024 01:48:38 +0000
Message-ID: <364090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364090
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When an article title ends with ".js", as in "Getting started with Node.js", then the generated URL will never load; it will always return a 404 error, and show in the error log as a failed attempt at opening a static file. It seems that the included nginx config matches a bit too generously on static asset extensions.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set up Bookstack via nixpkgs module and let it handle the nginx configuration, standard setup.
2. Create an article whose title ends with ".js"
3. Save the article, which attempts to load the article and produces a 404

## Expected behavior

Should show the article correctly.

## Screenshots

## Additional context

## Metadata

Cannot run metadata command for unclear reasons, but the system is running NixOS 24.11 deployed via Morph.

## Notify maintainers

@ymarkus

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364090
