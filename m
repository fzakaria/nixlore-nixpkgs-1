From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/gitlab: fix database config when no passwordfile is defined"
Date: Fri, 12 Jan 2024 01:00:39 +0000
Message-ID: <280392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280392
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#280009

This causes git clones over ssh to be broken

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280392
base-commit: 31c0f018ec7f91ef48d00aa3bb8611117b3f1510
