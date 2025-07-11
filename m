From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PR-based workflow for periodic merges
Date: Fri, 11 Jul 2025 15:29:22 +0000
Message-ID: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit: See https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3064099460 for the main idea of this issue - the PR based workflow for periodic merges.**

---

Sometimes `master` → `staging-next` → `staging` conflicts are trivial to fix, and sometimes they’re not. I think it would be nice to be able to see what’s going on without having to pull down the branches and commit to fixing it. It would also make it easier to see when there’s a clear relevant person that should be pinged to fix it. The job could print the conflicted hunks when it fails, or even include them in the [issue](https://github.com/NixOS/nixpkgs/pull/105153) comment.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424345
