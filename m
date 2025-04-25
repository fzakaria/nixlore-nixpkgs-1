From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] jetbrains-toolbox: format
Date: Fri, 25 Apr 2025 09:54:04 +0000
Message-ID: <401694.patch.0f7637f12e2d@nixpkgs.nixlore.dev>
In-Reply-To: <401694@nixpkgs.nixlore.dev>
References: <401694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401694/commits/0f7637f12e2d208a55bdbfe622f06c14fe5ffb1d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5a0735a4b18cbc66a46761c89803724c6c7f514)
---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 02041695eb18..e5d50b25d690 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -77,11 +77,11 @@ stdenv.mkDerivation {
     '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Jetbrains Toolbox";
     homepage = "https://jetbrains.com/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ AnatolyPopov ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ AnatolyPopov ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "jetbrains-toolbox";
   };
