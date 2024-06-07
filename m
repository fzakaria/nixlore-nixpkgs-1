From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] iina: sort meta alphabetically
Date: Fri, 07 Jun 2024 10:50:32 +0000
Message-ID: <317983.patch.8102ac1663dc@nixpkgs.nixlore.dev>
In-Reply-To: <317983@nixpkgs.nixlore.dev>
References: <317983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317983/commits/8102ac1663dc0c20a1e10e363cf36d6866dce9e2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b281e4f3008329550b6b50fe77191c1a8f7cf40)
---
 pkgs/by-name/ii/iina/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 2f6aaefd36dc..d1ca49d94ed6 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -27,12 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
-    homepage = "https://iina.io/";
     description = "The modern media player for macOS";
-    platforms = platforms.darwin;
+    homepage = "https://iina.io/";
     license = licenses.gpl3;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    mainProgram = "iina";
     maintainers = with maintainers; [ arkivm donteatoreo stepbrobd ];
+    mainProgram = "iina";
+    platforms = platforms.darwin;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 })
