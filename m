From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Test
Date: Wed, 03 Apr 2024 17:59:19 +0000
Message-ID: <301312.patch.36da6659911b@nixpkgs.nixlore.dev>
In-Reply-To: <301312@nixpkgs.nixlore.dev>
References: <301312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301312/commits/36da6659911bd9667b7ee7b9218ddf1e05a2d7a6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blastem/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blastem/package.nix b/pkgs/by-name/bl/blastem/package.nix
index f6b7206bd03c..6cc7e97c7c8b 100644
--- a/pkgs/by-name/bl/blastem/package.nix
+++ b/pkgs/by-name/bl/blastem/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchhg,
   pkg-config,
-  makeWrapper,
+  makeBinaryWrapper,
   SDL2,
   glew,
   gtk3,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   buildInputs = [
