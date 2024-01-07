From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5: drop unused libuv dependency
Date: Sun, 07 Jan 2024 05:07:24 +0000
Message-ID: <279294.patch.d5ce3d54ebb0@nixpkgs.nixlore.dev>
In-Reply-To: <279294@nixpkgs.nixlore.dev>
References: <279294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279294/commits/d5ce3d54ebb020768fd1578be6fc1a51d014e524
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index 39935fd373bb..356fd28e977b 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -20,7 +20,6 @@
 , enchant
 , gdk-pixbuf
 , libGL
-, libuv
 , libuuid
 , libselinux
 , libXdmcp
@@ -80,7 +79,6 @@ stdenv.mkDerivation rec {
     wayland-protocols
     json_c
     libGL
-    libuv
     libuuid
     libselinux
     libsepol
