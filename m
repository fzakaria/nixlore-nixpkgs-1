From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libheif: 1.19.8 -> 1.20.0
Date: Tue, 01 Jul 2025 21:46:31 +0000
Message-ID: <421621.patch.f17e0c27b3e5@nixpkgs.nixlore.dev>
In-Reply-To: <421621@nixpkgs.nixlore.dev>
References: <421621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421621/commits/f17e0c27b3e5ee64364920a8e8d3302dd0d82fcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libheif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index 0d5e976c27ff..5829fd44f761 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libheif";
-  version = "1.19.8";
+  version = "1.20.0";
 
   outputs = [
     "bin"
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     owner = "strukturag";
     repo = "libheif";
     rev = "v${version}";
-    hash = "sha256-p+VkIJrX/aN2ohSiDmev+6fbS9Lc7Jh14YwW5vLIjJw=";
+    hash = "sha256-GRkw8BRD2f5/qEvWfmtu4ME/0UKSzgjUpuZa43ZCCMs=";
   };
 
   nativeBuildInputs = [
