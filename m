From: "Blaz Prah" <blaz@echo.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fix maintainers
Date: Mon, 11 Mar 2024 17:46:29 +0000
Message-ID: <295071.patch.663ff97c9dcc@nixpkgs.nixlore.dev>
In-Reply-To: <295071@nixpkgs.nixlore.dev>
References: <295071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295071/commits/663ff97c9dcc8586196d02ab15387e81ccae65ec
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e5c183a2ee83..7db55abde505 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5075,11 +5075,6 @@
       fingerprint = "EE7D 158E F9E7 660E 0C33  86B2 8FC5 F7D9 0A5D 8F4D";
     }];
   };
-  doosty = {
-    name = "Doosty";
-    github = "Doosty";
-    githubId = 747588;
-  };
   donteatoreo = {
     name = "DontEatOreo";
     github = "DontEatOreo";
@@ -5088,6 +5083,11 @@
       fingerprint = "33CD 5C0A 673C C54D 661E  5E4C 0DB5 361B EEE5 30AB";
     }];
   };
+  doosty = {
+    name = "Doosty";
+    github = "Doosty";
+    githubId = 747588;
+  };
   doriath = {
     email = "tomasz.zurkowski@gmail.com";
     github = "doriath";
