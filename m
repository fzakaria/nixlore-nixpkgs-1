From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/dovecot: improve and harden systemd unit"
Date: Sun, 06 Jul 2025 00:13:37 +0000
Message-ID: <422817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#418722

Causes issues on two people's mailserver that I need to investigate.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422817
base-commit: a697a033bd07502703b151797085e5c7b64c6f31
