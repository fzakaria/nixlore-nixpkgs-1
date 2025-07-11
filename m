From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions: auto-update
Date: Fri, 11 Jul 2025 20:57:09 +0000
Message-ID: <424424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424424
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ran `./pkgs/desktops/gnome/extensions/update-extensions.py`.
- added 1 new collision (another System Monitor fork).

motivated by the Window Desaturation extension needing an update to unbreak on GNOME 48.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424424
base-commit: 87f9b0ebacf7331301f40d71c0b3829975aaf084
