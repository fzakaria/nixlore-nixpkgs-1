From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Wed, 29 Nov 2023 11:51:16 +0000
Message-ID: <270924.patch.a9e16bc6f50e@nixpkgs.nixlore.dev>
In-Reply-To: <270924@nixpkgs.nixlore.dev>
References: <270924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270924/commits/a9e16bc6f50e9123c34dc1742582a27fd339803f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72d6cf87aef85b02d8db5982491fb995c22e9684)
---
 .../desktops/gnome/extensions/collisions.json |   8 +
 .../gnome/extensions/extensionRenames.nix     |   6 +-
 .../desktops/gnome/extensions/extensions.json | 178 +++++++++++-------
 3 files changed, 124 insertions(+), 68 deletions(-)

[nixlore: this patch is 315724 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a9e16bc6f50e9123c34dc1742582a27fd339803f.patch
