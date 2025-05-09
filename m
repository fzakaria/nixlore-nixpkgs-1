From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/udev: verify udev rules using udevadm"
Date: Fri, 09 May 2025 21:57:48 +0000
Message-ID: <405717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405717
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#404323

Broke installer tests: https://hydra.nixos.org/eval/1815170

Reverting for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405717
base-commit: 551becc418b2ce0f4e95bee174371555f1a255d7
