From: "sebastianrasor" <sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yubikey-touch-detector - Remove opinionated --libnotify in systemd service unit
Date: Thu, 18 Jul 2024 05:24:53 +0000
Message-ID: <328095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328095
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including this opinionated argument completely removes the ability to change the behavior in `$XDG_CONFIG_HOME/yubikey-touch-detector/service.conf`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328095
base-commit: 90cdc7bd6f3c7e3b29cd1f2a08f838c7394584ce
