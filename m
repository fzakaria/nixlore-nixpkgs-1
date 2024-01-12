From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/gitlab: Add CI database connection for >=15.9"
Date: Fri, 12 Jan 2024 01:02:52 +0000
Message-ID: <280395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280395
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#274518

This causes git clones over ssh to be broken

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280395
base-commit: 29bc446b5c6942d4f613ab78aa8166e389d148cd
