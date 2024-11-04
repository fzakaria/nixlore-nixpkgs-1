From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objfw: 1.1.7 -> 1.2
Date: Mon, 04 Nov 2024 15:46:36 +0000
Message-ID: <353662.patch.2610fc983ab0@nixpkgs.nixlore.dev>
In-Reply-To: <353662@nixpkgs.nixlore.dev>
References: <353662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353662/commits/2610fc983ab0d678a0914a3b61367a4ead11777b
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 4a02e4989849..6b0efddb1741 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -9,13 +9,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "objfw";
-  version = "1.1.7";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "ObjFW";
     repo = "ObjFW";
-    rev = "refs/tags/1.1.7-release";
-    hash = "sha256-0ylG/2ZSO3b8zdh6W9QJH5OJW9V344CCik1DduV5mhI=";
+    rev = "refs/tags/1.2-release";
+    hash = "sha256-nGajiLYwkIDyJujN2zWULkQXKV2A2wzjYl9IoZBU/N4=";
   };
 
   nativeBuildInputs = [
