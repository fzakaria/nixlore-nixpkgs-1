From: "Daniel Mita" <966706+m-dango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Maintainter ordering
Date: Sat, 25 May 2024 13:56:25 +0000
Message-ID: <314600.patch.7f366f9fcf20@nixpkgs.nixlore.dev>
In-Reply-To: <314600@nixpkgs.nixlore.dev>
References: <314600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314600/commits/7f366f9fcf2085fb91c6195a1e818b5ea8b21063
X-GitHub-Login: m-dango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23dbea6168d8..9fce41200206 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13022,6 +13022,15 @@
     githubId = 1377571;
     name = "Matthew S. Daiter";
   };
+  m-dango = {
+    github = "m-dango";
+    githubId = 966706;
+    matrix = "@m-dango:beeper.com";
+    name = "Daniel Mita";
+    keys = [{
+      fingerprint = "69F7 7191 46B0 74E0 0F43 056C 6479 B966 8E88 BAFE";
+    }];
+  };
   mdarocha = {
     email = "marek@mdarocha.pl";
     github = "mdarocha";
@@ -14177,15 +14186,6 @@
     githubId = 9636071;
     name = "Myrl Hex";
   };
-  m-dango = {
-    github = "m-dango";
-    githubId = 966706;
-    matrix = "@m-dango:beeper.com";
-    name = "Daniel Mita";
-    keys = [{
-      fingerprint = "69F7 7191 46B0 74E0 0F43 056C 6479 B966 8E88 BAFE";
-    }];
-  };
   n00b0ss = {
     email = "nixpkgs@n00b0ss.de";
     github = "n00b0ss";
