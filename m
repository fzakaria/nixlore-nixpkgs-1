From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/eval: add swapfile to tackle recent borderline OOM
Date: Sun, 05 Jan 2025 17:56:43 +0000
Message-ID: <371203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371203
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed in https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1844961453.

After some discussion on Matrix with @infinisil, we think its best to just add swapfile back.

Due to recent issues where eval failing due to out of memory https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2566688172 https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2559907806 https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2543915995

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371203
base-commit: 8075165de7a2c09293d40703bdd72930dc629e47
