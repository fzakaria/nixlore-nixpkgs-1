From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "icu: refactor to avoid runtime dependency on bash"
Date: Fri, 19 Apr 2024 11:37:15 +0000
Message-ID: <305290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305290
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#304784 since it causes a mass-rebuild

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305290
base-commit: bd4ae0e121d1316a236da923e7e46ebab1fbc2c5
