From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen: change license to gpl3Plus
Date: Sun, 09 Jun 2024 10:32:58 +0000
Message-ID: <318501.patch.b4d62a957eb3@nixpkgs.nixlore.dev>
In-Reply-To: <318501@nixpkgs.nixlore.dev>
References: <318501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318501/commits/b4d62a957eb361e24118960e9e8567730daa13b5
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the `COPYING` file in the repository, the license is GPL3+.

https://git.savannah.gnu.org/cgit/screen.git/tree/COPYING?h=v.4.9.1
---
 pkgs/tools/misc/screen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index 1559aa11de4b..e7bb59dba863 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.gnu.org/software/screen/";
     description = "A window manager that multiplexes a physical terminal";
-    license = licenses.gpl2Plus;
+    license = licenses.gpl3Plus;
 
     longDescription =
       '' GNU Screen is a full-screen window manager that multiplexes a physical
