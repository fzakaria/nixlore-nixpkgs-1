From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add ananthb
Date: Mon, 30 Jun 2025 11:24:53 +0000
Message-ID: <421217.patch.f4da30f8803b@nixpkgs.nixlore.dev>
In-Reply-To: <421217@nixpkgs.nixlore.dev>
References: <421217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421217/commits/f4da30f8803bf8380e698fffca661a110bed2539
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3913b641ace1..94c5e8018f98 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1475,6 +1475,12 @@
     github = "an-empty-string";
     githubId = 681716;
   };
+  ananthb = {
+    email = "nixos-maint@devhuman.net";
+    github = "ananthb";
+    githubId = 3133350;
+    name = "Ananth Bhaskararaman";
+  };
   anas = {
     email = "anas.elgarhy.dev@gmail.com";
     github = "0x61nas";
@@ -9308,12 +9314,6 @@
     githubId = 1447245;
     name = "Robin Gloster";
   };
-  globule655 = {
-    email = "globule655@gmail.com";
-    github = "globule655";
-    githubId = 47015416;
-    name = "globule655";
-  };
   gm6k = {
     email = "nix@quidecco.pl";
     name = "Isidor Zeuner";
@@ -10552,11 +10552,6 @@
     github = "id3v1669";
     githubId = 57532211;
   };
-  idabzo = {
-    github = "idabzo";
-    githubId = 12761234;
-    name = "Ida Bzowska";
-  };
   idlip = {
     name = "Dilip";
     email = "igoldlip@gmail.com";
@@ -22917,10 +22912,7 @@
     github = "ShadowRZ";
     githubId = 23130178;
     name = "夜坂雅";
-    keys = [
-      { fingerprint = "3237 D49E 8F81 5A45 2133  64EA 4FF3 5790 F405 53A9"; }
-      { fingerprint = "AC59 7AD3 89D1 CC56 18AD  1ED9 B712 3A2B 6B0A E434"; }
-    ];
+    keys = [ { fingerprint = "3237 D49E 8F81 5A45 2133  64EA 4FF3 5790 F405 53A9"; } ];
   };
   shadows_withal = {
     email = "shadows@with.al";
