From: "DasenB" <DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nwg-displays: Default to enabled hyprland support
Date: Fri, 01 Mar 2024 10:15:53 +0000
Message-ID: <292512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292512
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``nix-shell -p nwg-displays`` fails on systems using hyprland if support is not enabled. To fix this the default was changed to enable support for hyprland. If users wish to disable it they still can do that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292512
base-commit: 1dfd9a62f32d09b918744985efb1b18e542f30d9
