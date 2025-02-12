From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] fix sort
Date: Wed, 12 Feb 2025 13:47:48 +0000
Message-ID: <381460.patch.b9b00d75451d@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/b9b00d75451d0f2d78d9fd65982e0b463782bf06
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 72053244fc84..b138e51a4f34 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3106,6 +3106,12 @@
     github = "bkchr";
     githubId = 5718007;
     name = "Bastian Köcher";
+  };
+    blackzeshi = {
+    name = "Blackzeshi";
+    email = "student7488@gmail.com";
+    gihub = "zeshi09";
+    githubId = 105582686;
   };
   blaggacao = {
     name = "David Arnold";
@@ -3119,12 +3125,6 @@
     github = "blakesmith";
     githubId = 44368;
   };
-  blackzeshi = {
-    name = "Blackzeshi";
-    email = "student7488@gmail.com";
-    gihub = "zeshi09";
-    githubId = 105582686;
-  };
   blankparticle = {
     name = "BlankParticle";
     email = "blankparticle@gmail.com";
