From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-ganesha: 15.13 -> 15.14
Date: Fri, 11 Dec 2026 11:52:13 +0000
Message-ID: <600752.patch.d442b3d2332b@nixpkgs.nixlore.dev>
In-Reply-To: <600752@nixpkgs.nixlore.dev>
References: <600752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600752/commits/d442b3d2332b76e3da89c1fc99d5e6deb5fe2746
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 316e2366cdbf..5042a43fca2f 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nfs-ganesha";
-  version = "15.13"; # nixpkgs-update: no auto update
+  version = "15.14"; # nixpkgs-update: no auto update
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nfs-ganesha";
     repo = "nfs-ganesha";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-aQHOfbvCEycHBoPh7gcJ4pTX70DRhRR1PiG/RB97+7s=";
+    hash = "sha256-EpSqWEpfBWz7/kClt6z5c7w06YtR2fKhljX7iYT3zDA=";
     fetchSubmodules = true;
   };
 
