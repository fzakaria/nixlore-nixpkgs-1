From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `setup.sh` Developer Experience
Date: Wed, 07 Sep 2022 16:22:33 +0000
Message-ID: <295037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295037
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

Working on `setup.sh` is pretty awful. Unless you cobble together your own workflow for it, it looks like
1. make a tiny change
2. mass-rebuild

This iteration cycle is longer than it needs to be and makes adequate testing practically infeasible to the point where we don't do it.

**Goal**

Before doing significant work on `setup.sh` I think we should pay attention to the developer experience.

Describe when this issues should be considered done

- [ ] a way to try override `setup.sh` for a single derivation, to allow experimentation (shortest feedback cycle while working on the implementation)
- [ ] beginnings of a test suite, so that we don't need to build all of nixpkgs to exercise typical corner cases, and so that TDD is viable
- [ ] a section in the Nixpkgs manual with some hints on how to hack on this. A README in its directory _might_ be an alternative.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295037
