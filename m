From: "Josh Rickmar" <jrick@zettaport.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl: 3.9.1 -> 3.9.2
Date: Sun, 12 May 2024 16:06:58 +0000
Message-ID: <311100.patch.946f3e330644@nixpkgs.nixlore.dev>
In-Reply-To: <311100@nixpkgs.nixlore.dev>
References: <311100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311100/commits/946f3e330644b9668c3b2332ab41e6b327a5966f
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 59bcae1cd87a..b2617cb77444 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -116,7 +116,7 @@ in {
   };
 
   libressl_3_9 = generic {
-    version = "3.9.1";
-    hash = "sha256-baC5VGlffuYrA/ZCAKik8Cr5Nxe2DM4Eq2yN8mLAelE=";
+    version = "3.9.2";
+    hash = "sha256-ewMdrGSlnrbuMwT3/7ddrTOrjJ0nnIR/ksifuEYGj5c=";
   };
 }
