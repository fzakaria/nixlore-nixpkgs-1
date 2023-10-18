From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gnomeExtensions: Update for GNOME 45
Date: Wed, 18 Oct 2023 13:18:27 +0000
Message-ID: <261831.patch.6577b09a53ae@nixpkgs.nixlore.dev>
In-Reply-To: <261831@nixpkgs.nixlore.dev>
References: <261831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261831/commits/6577b09a53aed6aa133e84616b770bd0fec34025
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   6 +
 pkgs/desktops/gnome/extensions/default.nix    |   3 +-
 .../gnome/extensions/extensionOverrides.nix   |  15 +-
 .../gtk4-ding_at_smedius.gitlab.com.patch     |  86 +--
 .../vitals_at_corecoding.com.patch            |  21 +-
 .../gnome/extensions/extensionRenames.nix     |  13 +-
 .../desktops/gnome/extensions/extensions.json | 569 +++++++++---------
 .../gnome/extensions/update-extensions.py     |   1 +
 pkgs/top-level/all-packages.nix               |   1 +
 9 files changed, 355 insertions(+), 360 deletions(-)

[nixlore: this patch is 4663411 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6577b09a53aed6aa133e84616b770bd0fec34025.patch
