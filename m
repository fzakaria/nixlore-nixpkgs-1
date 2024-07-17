From: "IbrahimOuhamou" <ouhamouy10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] changes 'popping-dikr/package.nix' removed comments, added license and maintainer
Date: Wed, 17 Jul 2024 12:34:05 +0000
Message-ID: <327904.patch.923dadfb6587@nixpkgs.nixlore.dev>
In-Reply-To: <327904@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904/commits/923dadfb6587b808a592a11e5fdbca9277eefd69
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popping-dikr/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/popping-dikr/package.nix b/pkgs/by-name/po/popping-dikr/package.nix
index 0c26c93ca31a..b9fbf00d950d 100644
--- a/pkgs/by-name/po/popping-dikr/package.nix
+++ b/pkgs/by-name/po/popping-dikr/package.nix
@@ -1,5 +1,3 @@
-# بسم الله الرحمن الرحيم
-# la ilaha illa Allah Mohammed Rassoul Allah
 { lib
 , stdenv
 , fetchgit
@@ -15,7 +13,6 @@ stdenv.mkDerivation rec {
 
   src = fetchgit {
     url = "https://github.com/muslimDevCommunity/PoppingDikr.git";
-    #url = "https://github.com/IbrahimOuhamou/popping-dikr.git";
     rev = "78239ee4aef80ab3d4aa0cea0602ee5a7b78136c";
     hash = "sha256-6uxvMTmRcGncVletEX2+GiIrZCX1gnG9lEp3ciwfL+A=";
     fetchSubmodules = true;
@@ -31,8 +28,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Dikr app that shows itself every now and then";
     homepage = "https://github.com/muslimDevCommunity/PoppingDikr";
-    # license = licenses.mit;
+    license = licenses.mit;
     mainProgram = "popping-dikr";
     inherit (zig.meta) platforms;
+    maintainers = with maintainers; [ IbrahimOuhamou ];
   };
 }
