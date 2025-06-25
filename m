From: "JasperSurmont" <jasper@surmont.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add jaspersurmont
Date: Wed, 25 Jun 2025 20:02:18 +0000
Message-ID: <420019.patch.24aea45df44f@nixpkgs.nixlore.dev>
In-Reply-To: <420019@nixpkgs.nixlore.dev>
References: <420019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420019/commits/24aea45df44f9706cc9357c43f12caebf7152a5b
X-GitHub-Login: JasperSurmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 11 +++++++++++
 pkgs/by-name/bo/bolt-launcher/package.nix |  2 +-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 940d7a59b496..ec0e12d1a4c7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11378,6 +11378,17 @@
     githubId = 6789916;
     name = "Jason Odoom";
   };
+  jaspersurmont = {
+    email = "jasper@surmont.dev";
+    github = "jaspersurmont";
+    githubId = 28810440;
+    name = "Jasper Surmont";
+    keys = [
+      {
+        fingerprint = "D70D 66E3 3D82 C3F8 0F31  BE15 D213 BED5 67B1 9AF5";
+      }
+    ];
+  };
   javaes = {
     email = "jan+dev@vanesdonk.de";
     github = "javaes";
diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 64ca0f2f81f6..6f510e0f405c 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -151,7 +151,7 @@ buildFHSEnv {
       Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).
     '';
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ nezia ];
+    maintainers = with lib.maintainers; [ nezia jaspersurmont ];
     platforms = lib.platforms.linux;
     mainProgram = "${bolt.name}";
   };
