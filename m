From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-vaapi-driver: 2.4.1-unstable-2024-10-27 -> 2.4.1-unstable-2024-10-29
Date: Thu, 07 Nov 2024 12:39:45 +0000
Message-ID: <354221.patch.0617418e80f9@nixpkgs.nixlore.dev>
In-Reply-To: <354221@nixpkgs.nixlore.dev>
References: <354221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354221/commits/0617418e80f9880cdcf8c2739ccb98cdbc8931ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-vaapi-driver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix
index bc008a3de1ca..ec93f3efe588 100644
--- a/pkgs/by-name/in/intel-vaapi-driver/package.nix
+++ b/pkgs/by-name/in/intel-vaapi-driver/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "intel-vaapi-driver";
-  version = "2.4.1-unstable-2024-10-27";
+  version = "2.4.1-unstable-2024-10-29";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-vaapi-driver";
-    rev = "d30e01329344858f3c84d0ef9c2b68cbde37bb9a";
-    hash = "sha256-hMXFLXXTe2qvdk8svVlJ0sWJUIv8lu5DXk53SlBO0Cg=";
+    rev = "fd727a4e9cb8b2878a1e93d4dddc8dd1c1a4e0ea";
+    hash = "sha256-OMFdRjzpUKdxB9eK/1OLYLaOC3NHnzZVxmh6yKrbYoE=";
   };
 
   # Set the correct install path:
