From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: Update Nix formatting team
Date: Tue, 04 Mar 2025 20:04:27 +0000
Message-ID: <387085.patch.654972b7328b@nixpkgs.nixlore.dev>
In-Reply-To: <387085@nixpkgs.nixlore.dev>
References: <387085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387085/commits/654972b7328bb2ca6c20d12baec4c715da865394
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://discourse.nixos.org/t/formatting-team-meeting-2024-11-26/56643
and https://discourse.nixos.org/t/formatting-team-meeting-2025-03-04/61161
---
 maintainers/team-list.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0e010b356d59..dddc736d2bee 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -378,13 +378,14 @@ with lib.maintainers;
       piegames
       infinisil
       das_j
-      tomberek
       _0x4A6F
+      MattSturgeon
+      jfly
       # Not in the maintainer list
       # Sereja313
     ];
-    scope = "Tentative Nix formatter team to be established in https://github.com/NixOS/rfcs/pull/166";
-    shortName = "Nix formatter team";
+    scope = "Nix formatting team: https://nixos.org/community/teams/formatting/";
+    shortName = "Nix formatting team";
   };
 
   freedesktop = {
