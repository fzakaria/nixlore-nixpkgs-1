From: "Lee" <lee@mtftm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: Correct maintainer sorting for Lee
Date: Thu, 03 Oct 2024 14:19:52 +0000
Message-ID: <346180.patch.5a80d3fdf93a@nixpkgs.nixlore.dev>
In-Reply-To: <346180@nixpkgs.nixlore.dev>
References: <346180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346180/commits/5a80d3fdf93aad289eca1fcc8011132bbf1ba489
X-GitHub-Login: Leetfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b6a999f13f17..1d1c7500dc2e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11814,6 +11814,13 @@
     githubId = 307744;
     name = "Adam Fidel";
   };
+  Lee = {
+    name = "Lee";
+    email = "lee@mtftm.com";
+    github = "Leetfs";
+    githubId = 50666532;
+    keys = [ { fingerprint = "16B6 8466 D702 DB58 D893 9F9F F524 9CF8 681F 623F"; } ];
+  };
   leemachin = {
     email = "me@mrl.ee";
     github = "leemeichin";
@@ -23876,12 +23883,5 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
-  Lee = {
-    name = "Lee";
-    email = "lee@mtftm.com";
-    github = "Leetfs";
-    githubId = 50666532;
-    keys = [ { fingerprint = "16B6 8466 D702 DB58 D893 9F9F F524 9CF8 681F 623F"; } ];
-  };
 }
 # Keep the list alphabetically sorted.
