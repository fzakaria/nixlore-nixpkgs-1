From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "tailscale: apply basic systemd hardening"
Date: Sat, 04 May 2024 21:33:17 +0000
Message-ID: <309119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309119
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#306241

This breaks core tailscale features (Tailscale SSH) and was dropped from upstream for good reasons (beyond "just" breaking on older systemd). Upstream Documentation includes an alternative unit file (https://tailscale.com/kb/1279/security-node-hardening) that can provide the same protections a little more sensibly if someone wishes to take the time to implement that in nix.

closes #308913

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309119
base-commit: d3ab98a81e140f8e650e20091458fbb41c63d340
