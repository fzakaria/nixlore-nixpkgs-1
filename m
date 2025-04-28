From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-menu-generator: 0.1.0-unstable-2025-03-08 -> 0.1.0-unstable-2025-04-26
Date: Mon, 28 Apr 2025 06:36:56 +0000
Message-ID: <402451.patch.d005738bef78@nixpkgs.nixlore.dev>
In-Reply-To: <402451@nixpkgs.nixlore.dev>
References: <402451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402451/commits/d005738bef78852f89521e0961ef99d4affeeb89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-menu-generator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-menu-generator/package.nix b/pkgs/by-name/la/labwc-menu-generator/package.nix
index a9599d1eeb24..7c5ad28f3217 100644
--- a/pkgs/by-name/la/labwc-menu-generator/package.nix
+++ b/pkgs/by-name/la/labwc-menu-generator/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-menu-generator";
-  version = "0.1.0-unstable-2025-03-08";
+  version = "0.1.0-unstable-2025-04-26";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-menu-generator";
-    rev = "f1aa43d776b702f29b7d1e32440f233927a1dfa9";
-    hash = "sha256-tjfFE2RJVOhJFw29+CZkLApVS4BTjGpT3cI2WStYAOo=";
+    rev = "1f5ff5d9ce672694f0e72e35bbc6e6dc91f5c54e";
+    hash = "sha256-n+NXiVxxq9spSzH2lQkgP5LdOSWdovS4tedzQqim4kc=";
   };
 
   nativeBuildInputs = [
