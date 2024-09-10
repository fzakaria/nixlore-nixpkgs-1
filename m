From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "modules/virtualisation: add shared options, merge various diskSize options"
Date: Tue, 10 Sep 2024 01:12:44 +0000
Message-ID: <340894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340894
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#339535

Breaks evaluation of all nixos tests, and is therefore a channel blocker.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340894
base-commit: 757e0a34b78e7f1c0b440ee1e7af2b388a52bd1c
