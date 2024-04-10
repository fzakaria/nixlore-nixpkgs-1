From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: realmd
Date: Wed, 10 Apr 2024 15:38:04 +0000
Message-ID: <303144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303144
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

realmd package is now available in nixpkgs: https://github.com/NixOS/nixpkgs/issues/302069

We can now start the work on the NixOS module.
As realmd is hard to package and run, this is a follow-up ticket for module development.

Prerequisites: add realmd package, reorganize Samba module, add support for Samba AD DC in Samba module, fix oddjobd module

- [x] https://github.com/NixOS/nixpkgs/pull/302083
- [x] https://github.com/NixOS/nixpkgs/pull/302195
- [x] https://github.com/NixOS/nixpkgs/pull/302645
- [x] https://github.com/NixOS/nixpkgs/pull/302681

Second step: create the realmd module

- [x] https://github.com/NixOS/nixpkgs/pull/372318

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303144
