From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] fix tauri version
Date: Tue, 04 Feb 2025 03:27:30 +0000
Message-ID: <379249.patch.6af55daa96d2@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/6af55daa96d20b7708db3d2b7328b5a7ab95269f
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index 194ed6d4ef57..3e11eda278ac 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
-  cargo-tauri,
+  cargo-tauri_1,
   darwin,
   glib-networking,
   nodejs_22,
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs =
     [
-      cargo-tauri.hook
+      cargo-tauri_1.hook
 
       nodejs_22
       pnpm_9.configHook
