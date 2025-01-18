From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] fcitx5-qt: fix strictDeps build
Date: Sat, 18 Jan 2025 19:16:39 +0000
Message-ID: <374868.patch.50c10b70f150@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/50c10b70f15061ed63e8ae4fd1e20676a6a0fb19
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index 0028eb5fc4e6..e7ada4963a1a 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -5,6 +5,7 @@
   cmake,
   extra-cmake-modules,
   fcitx5,
+  gettext,
   qtbase,
   qtwayland,
   wrapQtAppsHook,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
+    gettext
     wrapQtAppsHook
   ];
 
