From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [Backport release-24.11] gcsfuse: 2.5.1 -> 2.12.2
Date: Wed, 25 Jun 2025 17:29:14 +0000
Message-ID: <419977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419977
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains security fix for CVE-2025-27144.

Manual backport of #364915 #373715 #384363 #390822 #394194 #404936 #415050 to `release-24.11`.

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419977
base-commit: 3d00938488633d381ba94ff0b82f99510f98c206
