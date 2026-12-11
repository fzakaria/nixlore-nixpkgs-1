From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zerobyte: 0.43.2 -> 0.44.1
Date: Fri, 11 Dec 2026 17:06:16 +0000
Message-ID: <600911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600911
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #600878 (CVE-2026-149962).

[Zerobyte 0.44.1 release notes](https://github.com/nicotsx/zerobyte/releases/tag/v0.44.1):

> Added CSRF protection for session-authenticated API requests.

**Verification:** `nix-build -A zerobyte.tests.zerobyte --no-out-link` — passed on `x86_64-linux`.

**Backport:** `release-26.11`

Assisted-by: OpenCode (GPT-6.2 Sol)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600911
base-commit: 2c9b62e42091c40d8b242b25af322d775c3625c1
