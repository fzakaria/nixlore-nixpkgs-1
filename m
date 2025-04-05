From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] switched to correct license declaration.
Date: Sat, 05 Apr 2025 08:47:05 +0000
Message-ID: <396259.patch.a04697311df2@nixpkgs.nixlore.dev>
In-Reply-To: <396259@nixpkgs.nixlore.dev>
References: <396259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396259/commits/a04697311df21a77a55302ab86889d345e2cea5e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bevy skein uses the MIT ore the APACHE 2.0 license
---
 pkgs/by-name/be/bevy_skein/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
index 0ceffb6ab8a0..aa9d4dc4aaa3 100644
--- a/pkgs/by-name/be/bevy_skein/package.nix
+++ b/pkgs/by-name/be/bevy_skein/package.nix
@@ -38,7 +38,10 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Convert glTF extras to Bevy Components using reflection";
     homepage = "https://github.com/rust-adventure/skein";
-    license = licenses.mit;
+    license = with licenses; [
+      mit
+      asl20
+    ];
     maintainers = with maintainers; [ guelakais ];
     platforms = platforms.all;
   };
