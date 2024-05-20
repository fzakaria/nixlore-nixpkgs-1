From: "Emre YILMAZ" <z@emre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] changed sorting of maintainer delirehberi
Date: Mon, 20 May 2024 23:44:11 +0000
Message-ID: <313261.patch.d1da3600b812@nixpkgs.nixlore.dev>
In-Reply-To: <313261@nixpkgs.nixlore.dev>
References: <313261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313261/commits/d1da3600b812927869393e687ed2b2167e0733da
X-GitHub-Login: delirehberi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emre YILMAZ <z@emre.xyz>
---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0946e79aab9b..8d9d64221ba6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4837,6 +4837,12 @@
     github = "deliciouslytyped";
     githubId = 47436522;
     name = "deliciouslytyped";
+  };
+    delirehberi = {
+    email = "z@emre.xyz";
+    github = "delirehberi";
+    githubId = 803964;
+    name = "Emre Yilmaz";
   };
   delliott = {
     name = "Darragh Elliott";
@@ -22940,11 +22946,5 @@
     githubId = 	59917878;
     name = "Mathias Zhang";
   };
-  delirehberi = {
-    email = "z@emre.xyz";
-    github = "delirehberi";
-    githubId = 	803964;
-    name = "Emre Yilmaz";
-  };
 }
 /* Keep the list alphabetically sorted. */
