From: "Greaka" <git@greaka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers/team-list: add fslabs
Date: Tue, 27 Feb 2024 14:39:46 +0000
Message-ID: <291853.patch.0e5f44658ee6@nixpkgs.nixlore.dev>
In-Reply-To: <291853@nixpkgs.nixlore.dev>
References: <291853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291853/commits/0e5f44658ee645b05322c221f0e00b840991a8d2
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e0c1629a6f23..b2539cf31c82 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -345,6 +345,16 @@ with lib.maintainers; {
     shortName = "freedesktop.org packaging";
   };
 
+  fslabs = {
+    # Verify additions to this team with at least one already existing member of the team.
+    members = [
+      greaka
+      lpostula
+    ];
+    scope = "Group registration for packages maintained by Foresight Spatial Labs.";
+    shortName = "Foresight Spatial Labs employees";
+  };
+
   gcc = {
     members = [
       synthetica
