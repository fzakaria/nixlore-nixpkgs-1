From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/outline: add cyberus team as maintainer
Date: Tue, 30 Jul 2024 10:40:09 +0000
Message-ID: <331059.patch.20b3a5458d7d@nixpkgs.nixlore.dev>
In-Reply-To: <331059@nixpkgs.nixlore.dev>
References: <331059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331059/commits/20b3a5458d7d1edcd39ff14c90400a11e3f37f76
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/plausible.nix | 2 +-
 nixos/tests/outline.nix                       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
index 1f909bbd67a3..188b80ca43a1 100644
--- a/nixos/modules/services/web-apps/plausible.nix
+++ b/nixos/modules/services/web-apps/plausible.nix
@@ -329,6 +329,6 @@ in {
     ];
   };
 
-  meta.maintainers = with maintainers; [ xanderio ];
+  meta.maintainers = teams.cyberus.members;
   meta.doc = ./plausible.md;
 }
diff --git a/nixos/tests/outline.nix b/nixos/tests/outline.nix
index e45be37f5d3b..c7a34c5d6f85 100644
--- a/nixos/tests/outline.nix
+++ b/nixos/tests/outline.nix
@@ -13,7 +13,7 @@ in
 {
   name = "outline";
 
-  meta.maintainers = with lib.maintainers; [ xanderio ];
+  meta.maintainers = lib.teams.cyberus.members;
 
   nodes = {
     outline = { pkgs, config, ... }: {
