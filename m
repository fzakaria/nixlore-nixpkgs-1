From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warn but don't fail?
Date: Thu, 26 Jun 2025 21:29:24 +0000
Message-ID: <420343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420343
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When introducing a new rule, I'd like to grant developers some grace period. I'd like semgrep to print errors when ran, but not fail (non-zero exit code).

Ideally, I imagine this would be accomplished by some rules having error serverity level, and some other warning, and some flags passed to semgrep would print warnings, but not fail the run on them.

Since semgrep is already taking noticable time in our git commit hook, I'd like to avoid running it twice.

Is it already possible? If not, could be be added?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420343
