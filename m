From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: remove lilyinstarlight
Date: Tue, 02 Jul 2024 00:12:43 +0000
Message-ID: <323903.patch.fadcc5eae7a7@nixpkgs.nixlore.dev>
In-Reply-To: <323903@nixpkgs.nixlore.dev>
References: <323903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323903/commits/fadcc5eae7a72735e857c68a6050c5e64b0241f4
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 -------
 maintainers/team-list.nix       | 5 +----
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c360cac04422..60dd6afe3fd9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11428,13 +11428,6 @@
     githubId = 714;
     name = "Lily Ballard";
   };
-  lilyinstarlight = {
-    email = "lily@lily.flowers";
-    matrix = "@lily:lily.flowers";
-    github = "lilyinstarlight";
-    githubId = 298109;
-    name = "Lily Foster";
-  };
   limeytexan = {
     email = "limeytexan@gmail.com";
     github = "limeytexan";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 51b5f575487a..61ea0eaafce9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -709,10 +709,7 @@ with lib.maintainers;
   };
 
   node = {
-    members = [
-      lilyinstarlight
-      winter
-    ];
+    members = [ winter ];
     scope = "Maintain Node.js runtimes and build tooling.";
     shortName = "Node.js";
     enableFeatureFreezePing = true;
