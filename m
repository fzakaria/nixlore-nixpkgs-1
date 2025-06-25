From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [Backport release-24.11] git-lfs: 3.5.1 -> 3.6.1; assorted other commits
Date: Wed, 25 Jun 2025 04:15:09 +0000
Message-ID: <419769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419769
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport to `release-24.11` of:
* #357914
* #361797 (excluding the move to by-name)
* #373823 (which has a fix for CVE-2024-53263)
* 2 treewides, as applied to pkgs/applications/version-management/git-lfs/default.nix. **The cherry-pick check will fail due to these.**

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419769
base-commit: e3003c1464819fda468cf19dcb717e5c17f64d83
