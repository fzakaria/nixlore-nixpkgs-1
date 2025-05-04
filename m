From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "mihomo-party: mark as insecure"
Date: Sun, 04 May 2025 01:08:22 +0000
Message-ID: <404028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404028
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#403215

Apologies. Upon further investigation, found that the reported issue only affects the mihomo-party-helper component, which is specific to the Darwin (macOS) platform. Since the mihomo-party package in nixpkgs only supports Linux, this issue is not related to our package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404028
base-commit: 60d63205def2ae3268f42e239cc58d594244e4eb
