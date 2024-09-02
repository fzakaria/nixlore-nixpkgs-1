From: "Lana Black" <lana@illuminati.industries>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fooyin: 0.5.3 -> 0.7.0
Date: Mon, 02 Sep 2024 09:35:19 +0000
Message-ID: <338974.patch.dfd34370f3c1@nixpkgs.nixlore.dev>
In-Reply-To: <338974@nixpkgs.nixlore.dev>
References: <338974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338974/commits/dfd34370f3c1eec155575886f61a0c6d19bfa052
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 2b69b01e3e2f..cea9d7fc0d32 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -9,17 +9,18 @@
 , kdsingleapplication
 , pipewire
 , taglib
+, libvgm
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.5.3";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "ludouzi";
     repo = "fooyin";
     rev = "v" + finalAttrs.version;
-    hash = "sha256-h8unOzDSQ9ME6nbfLxau1EctJeNH8P2VG0IBQoqhwGs=";
+    hash = "sha256-9dr0WPBBUj82CBcs/3U8A17eQadgw6fy0evxE41FxFQ=";
   };
 
   buildInputs = [
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qtbase
     kdePackages.qtsvg
     taglib
+    libvgm
   ];
 
   nativeBuildInputs = [
