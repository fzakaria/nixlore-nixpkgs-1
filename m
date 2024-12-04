From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "stdenv: `runPhase` returns status"
Date: Wed, 04 Dec 2024 01:19:30 +0000
Message-ID: <361619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361619
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#330751

Breaks the build of systemdMinimal and can be reapplied once this is sorted out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361619
base-commit: 331228b6486fbf738af93564fac074b0cf7fdac5
