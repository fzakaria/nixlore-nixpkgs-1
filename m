From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "faiss: 1.7.4 -> 1.8.0"
Date: Fri, 26 Jul 2024 14:23:45 +0000
Message-ID: <330183.patch.e679a0644fd3@nixpkgs.nixlore.dev>
In-Reply-To: <330183@nixpkgs.nixlore.dev>
References: <330183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330183/commits/e679a0644fd32ce5787e67dc9f17f3a4dac4f689
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/faiss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 6dd0bb96e866..9b7b4d268197 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -26,7 +26,7 @@
 
 let
   pname = "faiss";
-  version = "1.8.0";
+  version = "1.7.4";
 
   inherit (cudaPackages) flags backendStdenv;
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     owner = "facebookresearch";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-nS8nhkNGGb2oAJKfr/MIAZjAwMxBGbNd16/CkEtv67I=";
+    hash = "sha256-WSce9X6sLZmGM5F0ZkK54VqpIy8u1VB0e9/l78co29M=";
   };
 
   patches = [
