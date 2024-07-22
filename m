From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swt_jdk8: drop
Date: Mon, 22 Jul 2024 11:25:15 +0000
Message-ID: <329133.patch.0f2782701195@nixpkgs.nixlore.dev>
In-Reply-To: <329133@nixpkgs.nixlore.dev>
References: <329133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329133/commits/0f2782701195c851936e87e9c9fffd36b88aa7f8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tuxguitar was the last user of this.
---
 pkgs/top-level/all-packages.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68449d817db5..a7d8fd1aa23f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23777,11 +23777,6 @@ with pkgs;
 
   smack = callPackage ../development/libraries/java/smack { };
 
-  swt_jdk8 = callPackage ../by-name/sw/swt/package.nix {
-    jdk = jdk8;
-  };
-
-
   ### DEVELOPMENT / LIBRARIES / JAVASCRIPT
 
   nodehun = callPackage ../development/tools/nodehun { };
