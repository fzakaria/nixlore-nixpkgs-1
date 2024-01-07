From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "gocode: remove"
Date: Sun, 07 Jan 2024 09:27:05 +0000
Message-ID: <279324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279324
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#276887

I've missed two references when removing this, and fixing causes a mass rebuild, so reverting on master and reopening on staging so that the packages don't stay broken during the staging cycle.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279324
base-commit: 98a658c95481056d5b5ece170274cdbc035daf78
