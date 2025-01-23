From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stenc: fix updateScript
Date: Thu, 23 Jan 2025 22:01:52 +0000
Message-ID: <376237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376237
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switch from gitUpdater to nix-update-script to avoid choosing rc versions

closes #373877

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376237
base-commit: 3b9a41c29e6603b582d76971e4b9192dc52318ec
