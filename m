From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnomeExtensions: auto-update
Date: Mon, 23 Sep 2024 07:41:03 +0000
Message-ID: <343905.patch.ef2e7324905e@nixpkgs.nixlore.dev>
In-Reply-To: <343905@nixpkgs.nixlore.dev>
References: <343905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343905/commits/ef2e7324905e3d3b2502db6f62e92d248f88ca27
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   32 +-
 .../gnome/extensions/extensionRenames.nix     |   26 +-
 .../desktops/gnome/extensions/extensions.json | 1684 +++++++++++------
 3 files changed, 1089 insertions(+), 653 deletions(-)

[nixlore: this patch is 2535061 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ef2e7324905e3d3b2502db6f62e92d248f88ca27.patch
