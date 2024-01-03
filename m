From: "Andrey" <34392986+TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] Update pkgs/by-name/ro/rogauracore/package.nix
Date: Wed, 03 Jan 2024 21:07:23 +0000
Message-ID: <278570.patch.9ae81ddf1fb6@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/9ae81ddf1fb65e2118a1090ebe78b6c425978e77
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/ro/rogauracore/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
index 02d5b7dac5e2..a82f61893b52 100644
--- a/pkgs/by-name/ro/rogauracore/package.nix
+++ b/pkgs/by-name/ro/rogauracore/package.nix
@@ -40,11 +40,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
     homepage = "https://github.com/wroberts/rogauracore";
-    maintainers = with maintainers; [ truebad0ur ];
-    licenses = licenses.mit;
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ truebad0ur ];
+    licenses = lib.licenses.mit;
+    platforms = lib.platforms.linux;
   };
 }
