From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Sun, 05 Jan 2025 19:30:33 +0000
Message-ID: <371228.patch.fbe1c7af2e9d@nixpkgs.nixlore.dev>
In-Reply-To: <371228@nixpkgs.nixlore.dev>
References: <371228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371228/commits/fbe1c7af2e9dc074e9964dea14f7b2d0c4083770
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d729de868927d78589fe7bb2db733b131626d117)
---
 .../desktops/gnome/extensions/collisions.json |   4 +
 .../gnome/extensions/extensionRenames.nix     |   3 +
 .../desktops/gnome/extensions/extensions.json | 567 +++++++++++-------
 3 files changed, 345 insertions(+), 229 deletions(-)

[nixlore: this patch is 770580 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/fbe1c7af2e9dc074e9964dea14f7b2d0c4083770.patch
