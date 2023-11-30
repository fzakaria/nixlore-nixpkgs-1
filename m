From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [DONTMERGE] stabilization branch for gcc13 upgrade
Date: Thu, 30 Nov 2023 04:13:39 +0000
Message-ID: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**DO NOT MERGE THIS PR**

This PR is the following three PRs, rebased onto `release-23.11`.  Once 23.11 hits ZHF I will know that any failures building this branch are due to gcc13, and will go through them manually one by one to fix them.  Then I will rebase back to `staging`.

- https://github.com/NixOS/nixpkgs/pull/269356
- https://github.com/NixOS/nixpkgs/pull/269403
- https://github.com/NixOS/nixpkgs/pull/268097

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271101
base-commit: a12e4b04bc9ad4ea46ef6e5f8be03a47294a5d1c
