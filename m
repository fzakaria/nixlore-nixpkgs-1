From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] goocanvas3: fix license
Date: Fri, 17 Jan 2025 01:57:16 +0000
Message-ID: <374429.patch.8c15a8dba587@nixpkgs.nixlore.dev>
In-Reply-To: <374429@nixpkgs.nixlore.dev>
References: <374429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374429/commits/8c15a8dba587780582ee4c2d8e4a0f2f5d12e5ac
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/goocanvas/3.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/goocanvas/3.x.nix b/pkgs/development/libraries/goocanvas/3.x.nix
index 9414d48662dc..4844be9c4a3a 100644
--- a/pkgs/development/libraries/goocanvas/3.x.nix
+++ b/pkgs/development/libraries/goocanvas/3.x.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Canvas widget for GTK based on the the Cairo 2D library";
     homepage = "https://gitlab.gnome.org/Archive/goocanvas";
-    license = lib.licenses.lgpl2; # https://gitlab.gnome.org/GNOME/goocanvas/-/issues/12
+    license = lib.licenses.lgpl2Plus; # The license contains the "or later" clause
     maintainers = with lib.maintainers; [
       bobby285271
       pandapip1
