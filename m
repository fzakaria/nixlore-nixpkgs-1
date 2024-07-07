From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnomeExtensions: auto-update
Date: Sun, 07 Jul 2024 12:56:49 +0000
Message-ID: <325257.patch.d4cac523d367@nixpkgs.nixlore.dev>
In-Reply-To: <325257@nixpkgs.nixlore.dev>
References: <325257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325257/commits/d4cac523d3675f79f0afc7ff2b7ef53fd0136ca7
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   3 +-
 .../gnome/extensions/extensionRenames.nix     |   1 +
 .../desktops/gnome/extensions/extensions.json | 488 +++++++++++-------
 3 files changed, 307 insertions(+), 185 deletions(-)

[nixlore: this patch is 730762 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/d4cac523d3675f79f0afc7ff2b7ef53fd0136ca7.patch
