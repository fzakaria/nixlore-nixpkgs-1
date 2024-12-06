From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 06 Dec 2024 22:04:59 +0000
Message-ID: <362585.patch.2f16c46098a4@nixpkgs.nixlore.dev>
In-Reply-To: <362585@nixpkgs.nixlore.dev>
References: <362585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362585/commits/2f16c46098a4c81656c3f74676d87e39f19e1264
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   8 +
 .../gnome/extensions/extensionRenames.nix     |   6 +
 .../desktops/gnome/extensions/extensions.json | 781 +++++++++++-------
 3 files changed, 492 insertions(+), 303 deletions(-)

[nixlore: this patch is 1026125 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/2f16c46098a4c81656c3f74676d87e39f19e1264.patch
