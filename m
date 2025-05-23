From: =?utf-8?q?=E5=A5=94=E8=B7=91=E7=9A=84=E5=B0=8F=E8=8D=89?= <hi@grass.show>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove runging-grass from maintainers
Date: Fri, 23 May 2025 02:50:34 +0000
Message-ID: <410007.patch.a490d1fbedee@nixpkgs.nixlore.dev>
In-Reply-To: <410007@nixpkgs.nixlore.dev>
References: <410007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410007/commits/a490d1fbedeedea484d1d07432cc8637e0479fa6
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/codeium/default.nix    | 2 +-
 pkgs/by-name/an/anytype/package.nix                             | 1 -
 pkgs/by-name/li/listen1/package.nix                             | 2 +-
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
index bb6ad95c94b5..1a4400b6e785 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
@@ -30,7 +30,7 @@ melpaBuild {
     description = "Free, ultrafast Copilot alternative for Emacs";
     homepage = "https://github.com/Exafunction/codeium.el";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.running-grass ];
+    maintainers = [ ];
     inherit (codeium.meta) platforms;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index d59a40637481..268e3734b812 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -123,7 +123,6 @@ buildNpmPackage {
     license = lib.licenses.unfreeRedistributable;
     mainProgram = "anytype";
     maintainers = with lib.maintainers; [
-      running-grass
       autrimpo
       adda
     ];
diff --git a/pkgs/by-name/li/listen1/package.nix b/pkgs/by-name/li/listen1/package.nix
index f159d5d42514..30f32f42b0e1 100644
--- a/pkgs/by-name/li/listen1/package.nix
+++ b/pkgs/by-name/li/listen1/package.nix
@@ -28,7 +28,7 @@ appimageTools.wrapType2 {
     description = "One for all free music in China";
     homepage = "http://listen1.github.io/listen1/";
     license = licenses.mit;
-    maintainers = with maintainers; [ running-grass ];
+    maintainers = with maintainers; [ ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     mainProgram = "listen1";
