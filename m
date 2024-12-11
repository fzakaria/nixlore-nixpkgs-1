From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Wed, 11 Dec 2024 11:36:27 +0000
Message-ID: <364201.patch.d729de868927@nixpkgs.nixlore.dev>
In-Reply-To: <364201@nixpkgs.nixlore.dev>
References: <364201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364201/commits/d729de868927d78589fe7bb2db733b131626d117
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   4 +
 .../gnome/extensions/extensionRenames.nix     |   3 +
 .../desktops/gnome/extensions/extensions.json | 567 +++++++++++-------
 3 files changed, 345 insertions(+), 229 deletions(-)

[nixlore: this patch is 770511 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/d729de868927d78589fe7bb2db733b131626d117.patch
