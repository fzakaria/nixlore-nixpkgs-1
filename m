From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "syslinux: Use Nixpkgs' gnu-efi"
Date: Tue, 04 Jun 2024 09:18:51 +0000
Message-ID: <317153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317153
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#317030

Somehow, this breaks ISO boot, and Samuel is probably asleep by now, so let's just revert and fix later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/317153
base-commit: c913b9619f7fdc385b38c4c6eb003a02b292c2c3
