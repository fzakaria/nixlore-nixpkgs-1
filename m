From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: request to join postgres team
Date: Mon, 04 Nov 2024 17:08:32 +0000
Message-ID: <353673.patch.bae40fde999b@nixpkgs.nixlore.dev>
In-Reply-To: <353673@nixpkgs.nixlore.dev>
References: <353673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353673/commits/bae40fde999b2553b2d7711db5c858d3d71d8779
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3b041aab6d0c..8c13341ace6a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -845,7 +845,10 @@ with lib.maintainers;
   };
 
   postgres = {
-    members = [ thoughtpolice ];
+    members = [
+      samrose
+      thoughtpolice
+    ];
     scope = "Maintain the PostgreSQL package and plugins along with the NixOS module.";
     shortName = "PostgreSQL";
   };
