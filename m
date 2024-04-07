From: "Vilsol" <me@vil.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Sun, 07 Apr 2024 02:57:22 +0000
Message-ID: <302252.patch.bdaad58e37bc@nixpkgs.nixlore.dev>
In-Reply-To: <302252@nixpkgs.nixlore.dev>
References: <302252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302252/commits/bdaad58e37bc34f48eaa3f1ebc13fc130f90290b
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   4 +
 .../desktops/gnome/extensions/extensions.json | 751 ++++++++++--------
 2 files changed, 405 insertions(+), 350 deletions(-)

[nixlore: this patch is 1414868 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/bdaad58e37bc34f48eaa3f1ebc13fc130f90290b.patch
