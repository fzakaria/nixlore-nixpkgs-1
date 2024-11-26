From: "tengkuizdihar" <tengkuizdihar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pegasus-frontend: 0-unstable-2023-12-05 -> 0-unstable-2024-11-11
Date: Tue, 26 Nov 2024 14:44:55 +0000
Message-ID: <359306.patch.535e0c8a5824@nixpkgs.nixlore.dev>
In-Reply-To: <359306@nixpkgs.nixlore.dev>
References: <359306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359306/commits/535e0c8a58247ddfad00cd3a3f13fa2bf58c0cb4
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pegasus-frontend/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
index 1b1a6d38294c..be763bc6ae72 100644
--- a/pkgs/games/pegasus-frontend/default.nix
+++ b/pkgs/games/pegasus-frontend/default.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation rec {
   pname = "pegasus-frontend";
-  version = "0-unstable-2023-12-05";
+  version = "0-unstable-2024-11-11";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
-    rev = "86d3eed534ef8e79f412270b955dc2ffd4d172a3";
+    rev = "54362976fd4c6260e755178d97e9db51f7a896af";
     fetchSubmodules = true;
-    hash = "sha256-lUoL63yFOVwTOcsGd8+pWqgcS5b3a6uuR8M4L6OvlXM=";
+    hash = "sha256-DqtkvDg0oQL9hGB+6rNXe3sDBywvnqy9N31xfyl6nbI=";
   };
 
   nativeBuildInputs = [
