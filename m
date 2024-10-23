From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: audit 4.0 -> 4.0.2
Date: Wed, 23 Oct 2024 04:11:34 +0000
Message-ID: <350628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350628
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: audit
- Latest released version: 4.0.2

- Current version on the unstable channel: 4.0
- Current version on the stable/release channel: 4.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Audit 4.0.1 was released on March 11th and Audit 4.0.2 on August 8th.  Therefore this package is approximately 7 months stale at this point.

I attempted to offer the patch myself, but the same issue occurs as is mentioned in https://github.com/NixOS/nixpkgs/pull/281660#issuecomment-2178294448 - a build cycle is detected.  There is no documentation that I can find on what this means.  The best bit is that I found an article from someone else with a similar issue (https://alberand.com/nix-notes.html#error-cycle-detected-in-build-of-nixstorexxxdrv-in-the-references-of-output-bin-from-output-out) who said that they had no idea why it happened and to just delete the output [which, surely, cannot be right!].

**Notify maintainers**

@AndersonTorres

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350628
