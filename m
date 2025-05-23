From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesheets: 0-unstable-2025-05-11 -> 0-unstable-2025-05-19
Date: Fri, 23 May 2025 14:34:52 +0000
Message-ID: <410191.patch.4e6aa99fe277@nixpkgs.nixlore.dev>
In-Reply-To: <410191@nixpkgs.nixlore.dev>
References: <410191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410191/commits/4e6aa99fe277d1244f5cea7c309ba3bd2c182383
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treesheets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treesheets/package.nix b/pkgs/by-name/tr/treesheets/package.nix
index 301ed618d373..9c57eb2a3cbe 100644
--- a/pkgs/by-name/tr/treesheets/package.nix
+++ b/pkgs/by-name/tr/treesheets/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "treesheets";
-  version = "0-unstable-2025-05-11";
+  version = "0-unstable-2025-05-19";
 
   src = fetchFromGitHub {
     owner = "aardappel";
     repo = "treesheets";
-    rev = "eaa194be2ab7305de4542bbaa9efb9847c111922";
-    hash = "sha256-62xGpy93zGLqlwLGNGGWNSIjDzYNPVgb0Eer+e1LtxM=";
+    rev = "a64445212a224b48c3daf054433a7ff68906670a";
+    hash = "sha256-o2En1E6MaYZcQLRPl4uU3isM2Q3aiu7mQ88ZJq1vrmo=";
   };
 
   nativeBuildInputs = [
