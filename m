From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "check-meta: Expose checkValidity and add to all-packages"
Date: Thu, 23 Jan 2025 13:14:51 +0000
Message-ID: <376123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#339597

Breaks eval. Feel free to reapply once fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376123
base-commit: 1bc6f84ea8828af6e24449745d6a3be1b5bc613c
