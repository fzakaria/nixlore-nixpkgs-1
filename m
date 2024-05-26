From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zathura: update homepage
Date: Sun, 26 May 2024 18:51:42 +0000
Message-ID: <314916.patch.0d29dc5000b6@nixpkgs.nixlore.dev>
In-Reply-To: <314916@nixpkgs.nixlore.dev>
References: <314916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314916/commits/0d29dc5000b6011fdaeb71031cdad70be44944e6
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/core/default.nix | 2 +-
 pkgs/applications/misc/zathura/wrapper.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 8dd529c6b6cc..fdaf6e722e57 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = gitUpdater { };
 
   meta = with lib; {
-    homepage = "https://git.pwmt.org/pwmt/zathura";
+    homepage = "https://pwmt.org/projects/zathura";
     description = "A core component for zathura PDF viewer";
     license = licenses.zlib;
     platforms = platforms.unix;
diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 627ad07ca9a7..0294d0efadf9 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -38,7 +38,7 @@ symlinkJoin {
     '';
 
   meta = with lib; {
-    homepage = "https://git.pwmt.org/pwmt/zathura/";
+    homepage = "https://pwmt.org/projects/zathura/";
     description = "A highly customizable and functional PDF viewer";
     longDescription = ''
       Zathura is a highly customizable and functional PDF viewer based on the
