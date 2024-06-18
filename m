From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [24.05] Revert "julia-mono: 0.054 -> 0.055"
Date: Tue, 18 Jun 2024 10:38:49 +0000
Message-ID: <320748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320748
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This updates either crashes or completely breaks text rendeding in programs based on Xft.
See https://github.com/NixOS/nixpkgs/issues/320702

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320748
base-commit: 03938a7a09ba31f39eae5384dc14617950d4b2c8
