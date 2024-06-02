From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: refactor defaultPath substitution
Date: Sun, 02 Jun 2024 22:34:20 +0000
Message-ID: <316750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316750
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-24.05`, triggered by a label in #306716.

* [x] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.
  * (`@SomeoneSerge`: there's a deficiency in the current implementation of the derivation, and #306716 was the 1st out of two steps addressing it; cf the PRs for details)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316750
base-commit: 4e08cafd686c7b2a191a82e593762c3a095f88eb
