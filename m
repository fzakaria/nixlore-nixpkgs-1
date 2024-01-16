From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.systemd: fix build
Date: Tue, 16 Jan 2024 12:42:13 +0000
Message-ID: <281323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281323
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #239201 broke systemd for musl.

Targets master despite a build dependency on #278994, which is unavailable in master [yet](https://nixpk.gs/pr-tracker.html?pr=278994).

Fixes: https://github.com/NixOS/nixpkgs/issues/280738

Co-authored-by: @nesteroff @yu-re-ka

Supersedes 281068 (mass notification issue).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281323
base-commit: 9716167383fd32d2766ee6ff640ee7b5fa4a0364
