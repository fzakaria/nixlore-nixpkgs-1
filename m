From: "Zyansheep" <zyansheep@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: remove zyansheep from maintainers list
Date: Tue, 02 Jul 2024 15:41:45 +0000
Message-ID: <324081.patch.6cf6e92fdc42@nixpkgs.nixlore.dev>
In-Reply-To: <324081@nixpkgs.nixlore.dev>
References: <324081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324081/commits/6cf6e92fdc4248a8ccf36c1fdb65cea5b4539102
X-GitHub-Login: zyansheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index 0590cb37de8b..f09541a3f57d 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -33,7 +33,7 @@ appimageTools.wrapType2 rec {
     homepage = "https://www.lunarclient.com/";
     license = with licenses; [ unfree ];
     mainProgram = "lunar-client";
-    maintainers = with maintainers; [ zyansheep Technical27 surfaceflinger ];
+    maintainers = with maintainers; [ Technical27 surfaceflinger ];
     platforms = [ "x86_64-linux" ];
   };
 }
