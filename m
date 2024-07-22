From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finamp: 0.9.8-beta -> 0.9.9-beta
Date: Mon, 22 Jul 2024 03:42:38 +0000
Message-ID: <329061.patch.26ddd3731ec1@nixpkgs.nixlore.dev>
In-Reply-To: <329061@nixpkgs.nixlore.dev>
References: <329061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329061/commits/26ddd3731ec169adf1ad1670c22748cc6edad5d2
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmshrv/finamp/compare/0.9.8-beta...0.9.9-beta
---
 pkgs/by-name/fi/finamp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index 9d6d222e77b4..fd7a7da55c3f 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -8,7 +8,7 @@
 , makeDesktopItem
 }:
 let
-  version = "0.9.8-beta";
+  version = "0.9.9-beta";
 in
 flutter322.buildFlutterApplication {
   inherit version;
@@ -17,7 +17,7 @@ flutter322.buildFlutterApplication {
     owner = "jmshrv";
     repo = "finamp";
     rev = version;
-    hash = "sha256-lvjhA+hdCXgDsrNhNw4Tiq6ZgkYlPuMeHha8OJNF1TI=";
+    hash = "sha256-cCXDvsXgA/B274pQzyQRzmzz0QvqcFMLQrUjDU/B08Y=";
   };
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
