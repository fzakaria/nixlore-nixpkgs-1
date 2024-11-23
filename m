From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-play: 1.5.8 -> 1.6.3
Date: Sat, 23 Nov 2024 14:34:21 +0000
Message-ID: <358456.patch.ca1f1341e0e0@nixpkgs.nixlore.dev>
In-Reply-To: <358456@nixpkgs.nixlore.dev>
References: <358456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358456/commits/ca1f1341e0e0179b6e3b193e81ff8ce82f89091f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-play/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-play/package.nix b/pkgs/by-name/go/google-play/package.nix
index 4dece9445825..c404013adc2d 100644
--- a/pkgs/by-name/go/google-play/package.nix
+++ b/pkgs/by-name/go/google-play/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "google-play";
-  version = "1.5.8";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "3052";
     repo = "google";
     rev = "v${version}";
-    hash = "sha256-viAqy/vFbkzW45oCUd3kvkR/8BzPYe/XdPJEpeSmcY0=";
+    hash = "sha256-Wf7k76TXBr10FIclo/Ny8MLDDSNXu54JTDS0vfw4UXA=";
   };
 
   subPackages = [
@@ -20,7 +20,7 @@ buildGoModule rec {
     "internal/badging"
   ];
 
-  vendorHash = "sha256-C04/LcTcXaVzl74cTJBIZT+1mBw+cmOT8TllWIm4Jt4=";
+  vendorHash = "sha256-NVN5qoGXiL6lOPZejUhK55EuzF7R0KsIT+2oCzK+Qg0=";
 
   meta = {
     description = "CLI app to download APK from Google Play or send API requests";
