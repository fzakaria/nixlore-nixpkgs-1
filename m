From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libchdr: 0-unstable-2025-12-27 -> 0-unstable-2026-11-28
Date: Fri, 11 Dec 2026 11:45:27 +0000
Message-ID: <600748.patch.7fb43f5cd278@nixpkgs.nixlore.dev>
In-Reply-To: <600748@nixpkgs.nixlore.dev>
References: <600748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600748/commits/7fb43f5cd2785131b46ae4515e65a5b501286468
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New functions needed by ps3netsrv-go
---
 pkgs/by-name/li/libchdr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libchdr/package.nix b/pkgs/by-name/li/libchdr/package.nix
index 453c20d9382c..96ab55f9afb5 100644
--- a/pkgs/by-name/li/libchdr/package.nix
+++ b/pkgs/by-name/li/libchdr/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "libchdr";
-  version = "0-unstable-2025-12-27";
+  version = "0-unstable-2026-11-28";
 
   src = fetchFromGitHub {
     owner = "rtissera";
     repo = "libchdr";
-    rev = "07a7dad23378b001f4ab174ef51bd6553f883edd";
-    hash = "sha256-FCZ442mDF/pO5sNHNcPtWxSOB8o3I0YwwNXzu1B2vVQ=";
+    rev = "72db197125ab29f1ef3bec4066884ec0e10851c8";
+    hash = "sha256-acBxiUhEc/PAaXzXCCBXuwUR3AN3Zh0innN3vyksXac=";
   };
 
   nativeBuildInputs = [
