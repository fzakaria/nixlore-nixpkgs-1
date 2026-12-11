From: "Chris Marchesi" <chrism@vancluevertech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egl-wayland2: 1.0.2 -> 1.0.3
Date: Fri, 11 Dec 2026 19:12:10 +0000
Message-ID: <600963.patch.d341b2138cd7@nixpkgs.nixlore.dev>
In-Reply-To: <600963@nixpkgs.nixlore.dev>
References: <600963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600963/commits/d341b2138cd75e17dcdf0472e0c4ea458d05a86a
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
    https://github.com/NVIDIA/egl-wayland2/releases/tag/v1.0.3
---
 pkgs/by-name/eg/egl-wayland2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eg/egl-wayland2/package.nix b/pkgs/by-name/eg/egl-wayland2/package.nix
index 8dd9d5c94b4c..d1d0fd687a6f 100644
--- a/pkgs/by-name/eg/egl-wayland2/package.nix
+++ b/pkgs/by-name/eg/egl-wayland2/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "egl-wayland2";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "egl-wayland2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oL5qXRmPqOASfEQN7eEltDj4+R2JxczDrKWWkY29amQ=";
+    hash = "sha256-L/QsY6BUF1rNczclCjd4J2JNsNti+7aEpvkrnaIHTbM=";
   };
 
   depsBuildBuild = [
