From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Backport release-24.11] octoprint: 1.10.3 -> 1.11.2
Date: Sun, 22 Jun 2025 16:04:07 +0000
Message-ID: <419030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419030
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #400841 #403398 #408118 #415891 to `release-24.11`. Fixes 3 security issues.

- [x] #419023 should be merged before this; I'll rebase and undraft after it's merged.
- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419030
base-commit: c5e6083144adfcb2ebeb307c8d1f41bf7e4fa3f1
