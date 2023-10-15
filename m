From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gnomeExtensions: Update for GNOME 45"
Date: Sun, 15 Oct 2023 11:25:28 +0000
Message-ID: <261196.patch.23b238fc9bbf@nixpkgs.nixlore.dev>
In-Reply-To: <261196@nixpkgs.nixlore.dev>
References: <261196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261196/commits/23b238fc9bbf5f9c66680741b184fb5c943d3fbc
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   6 -
 pkgs/desktops/gnome/extensions/default.nix    |   3 +-
 .../gnome/extensions/extensionRenames.nix     |  13 +-
 .../desktops/gnome/extensions/extensions.json | 502 +++++++++---------
 .../gnome/extensions/update-extensions.py     |   1 -
 pkgs/top-level/all-packages.nix               |   1 -
 6 files changed, 247 insertions(+), 279 deletions(-)

[nixlore: this patch is 4314447 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/23b238fc9bbf5f9c66680741b184fb5c943d3fbc.patch
