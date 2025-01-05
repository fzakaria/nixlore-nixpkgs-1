From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] gnomeExtensions: auto-update
Date: Sun, 05 Jan 2025 14:48:31 +0000
Message-ID: <371146.patch.90bbb3791bc3@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/90bbb3791bc37bcefcaee154c7e5f2dea33b1082
X-GitHub-Login: yechielw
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/90bbb3791bc37bcefcaee154c7e5f2dea33b1082.patch
