From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [Backport release-24.05] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sun, 14 Jul 2024 12:58:56 +0000
Message-ID: <327102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327102
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-24.05`, triggered by a label in #325540.

* [x] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases). EDIT(@SomeoneSerge): the fixes are backportable, the interface changes will go away
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327102
base-commit: 53e81e790209e41f0c1efa9ff26ff2fd7ab35e27
