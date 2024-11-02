From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "NixOS `apply` script"
Date: Sat, 02 Nov 2024 00:01:04 +0000
Message-ID: <353030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353030
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#344407

This has broken nixos-rebuild switch so that it no longer updates the profile, which has bad consequences including not updating the systemd-boot menu with new generations.

We can try again with a bug fix if we can test it better, or IMO it would probably be better to try again post-24.11.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/353030
base-commit: 9e273e5e11c0808e7f345a61e791efb722e5ccbf
