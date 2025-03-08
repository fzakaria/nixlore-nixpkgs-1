From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anup: run nixfmt-rfc-style
Date: Sat, 08 Mar 2025 02:30:27 +0000
Message-ID: <388115.patch.75778658c0f0@nixpkgs.nixlore.dev>
In-Reply-To: <388115@nixpkgs.nixlore.dev>
References: <388115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388115/commits/75778658c0f01714505588216223457dcd83762a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anup/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/anup/package.nix b/pkgs/by-name/an/anup/package.nix
index 8aa85f3f8a07..c40278653f65 100644
--- a/pkgs/by-name/an/anup/package.nix
+++ b/pkgs/by-name/an/anup/package.nix
@@ -21,11 +21,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-925R5pG514JiA7iUegFkxrDpA3o7T/Ct4Igqqcdo3rw=";
 
-  buildInputs =
-    [
-      sqlite
-      xdg-utils
-    ];
+  buildInputs = [
+    sqlite
+    xdg-utils
+  ];
 
   meta = {
     homepage = "https://github.com/Acizza/anup";
