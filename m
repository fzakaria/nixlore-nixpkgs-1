From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-23.11] lib.attrsets.matchAttrs: Avoid some list allocations when walking structure
Date: Mon, 27 Nov 2023 13:45:07 +0000
Message-ID: <270420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270420
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-23.11`, triggered by a label in #269552.

* [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270420
base-commit: f9e160416542d790ad6ea5969da792c24601e5b3
