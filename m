From: "George" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] maintainer: Fix wrong position
Date: Fri, 14 Mar 2025 22:16:38 +0000
Message-ID: <389959.patch.b79ccfb27a91@nixpkgs.nixlore.dev>
In-Reply-To: <389959@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959/commits/b79ccfb27a9121b4242a2966d8329c8fc53720ab
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 477f0ff7fca0..227603853cf4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22476,6 +22476,12 @@
     githubId = 16364318;
     name = "Jeffrey Harmon";
   };
+  Squawkykaka = {
+    email = "squawkykaka@gmail.com";
+    github = "squawkykaka";
+    githubId = 100256401;
+    name = "Squawkykaka";
+  };
   srghma = {
     email = "srghma@gmail.com";
     github = "srghma";
@@ -22530,12 +22536,6 @@
     githubId = 8668915;
     name = "Stephane Schitter";
   };
-  Squawkykaka = {
-    email = "squawkykaka@gmail.com";
-    github = "squawkykaka";
-    githubId = 100256401;
-    name = "Squawkykaka";
-  };
   staccato = {
     name = "staccato";
     email = "moveq@riseup.net";
