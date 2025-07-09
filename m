From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/geospatial: update team description
Date: Wed, 09 Jul 2025 08:38:38 +0000
Message-ID: <423724.patch.b879c671091a@nixpkgs.nixlore.dev>
In-Reply-To: <423724@nixpkgs.nixlore.dev>
References: <423724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423724/commits/b879c671091aca4ac1cc8d8a664f8db75e59669b
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2cf64879652b..07c3bb3ab881 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -478,7 +478,7 @@ with lib.maintainers;
       willcohen
     ];
     githubTeams = [ "geospatial" ];
-    scope = "Maintain geospatial packages.";
+    scope = "Maintain geospatial, remote sensing and OpenStreetMap software.";
     shortName = "Geospatial";
     enableFeatureFreezePing = true;
   };
