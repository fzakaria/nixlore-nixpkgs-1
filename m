From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] rojo: update meta attributes
Date: Sat, 03 May 2025 15:41:21 +0000
Message-ID: <403942.patch.5d7f4573eac0@nixpkgs.nixlore.dev>
In-Reply-To: <403942@nixpkgs.nixlore.dev>
References: <403942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403942/commits/5d7f4573eac0769c9e7951f6017cebb8ebeca989
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rojo/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ro/rojo/package.nix b/pkgs/by-name/ro/rojo/package.nix
index 951d82f7c531..8c2434f16fed 100644
--- a/pkgs/by-name/ro/rojo/package.nix
+++ b/pkgs/by-name/ro/rojo/package.nix
@@ -37,15 +37,15 @@ rustPlatform.buildRustPackage rec {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
+    changelog = "https://github.com/rojo-rbx/rojo/blob/v${version}/CHANGELOG.md";
     description = "Project management tool for Roblox";
-    mainProgram = "rojo";
-    longDescription = ''
-      Rojo is a tool designed to enable Roblox developers to use professional-grade software engineering tools.
-    '';
-    homepage = "https://rojo.space";
     downloadPage = "https://github.com/rojo-rbx/rojo/releases/tag/v${version}";
-    changelog = "https://github.com/rojo-rbx/rojo/raw/v${version}/CHANGELOG.md";
+    homepage = "https://rojo.space";
     license = lib.licenses.mpl20;
+    longDescription = ''
+      Tool designed to enable Roblox developers to use professional-grade software engineering tools.
+    '';
+    mainProgram = "rojo";
     maintainers = with lib.maintainers; [ wackbyte ];
   };
 }
