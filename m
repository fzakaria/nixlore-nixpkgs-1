From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Fri, 21 Feb 2025 12:46:17 +0000
Message-ID: <383924.patch.459d3878eeec@nixpkgs.nixlore.dev>
In-Reply-To: <383924@nixpkgs.nixlore.dev>
References: <383924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383924/commits/459d3878eeec96353f8f2d741eab7b8c65829c4e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ec9f45318c1f59294a0b86ea698f5cc7f14e7be)
---
 .../desktops/gnome/extensions/collisions.json |    4 +
 .../gnome/extensions/extensionRenames.nix     |    3 +
 .../desktops/gnome/extensions/extensions.json | 1027 ++++++++++-------
 3 files changed, 594 insertions(+), 440 deletions(-)

[nixlore: this patch is 1412933 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/459d3878eeec96353f8f2d741eab7b8c65829c4e.patch
