From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlmmj: 1.4.7 -> 1.5.0
Date: Thu, 30 Jan 2025 01:02:57 +0000
Message-ID: <377855.patch.6428a4e1b1e2@nixpkgs.nixlore.dev>
In-Reply-To: <377855@nixpkgs.nixlore.dev>
References: <377855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377855/commits/6428a4e1b1e28607b6be532914696ec6ebf69d2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlmmj/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mlmmj/package.nix b/pkgs/by-name/ml/mlmmj/package.nix
index f49a58338cbc..f7a685091de8 100644
--- a/pkgs/by-name/ml/mlmmj/package.nix
+++ b/pkgs/by-name/ml/mlmmj/package.nix
@@ -9,14 +9,14 @@
 }:
 stdenv.mkDerivation rec {
   pname = "mlmmj";
-  version = "1.4.7";
+  version = "1.5.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = pname;
     repo = pname;
     rev = "refs/tags/RELEASE_" + lib.replaceStrings [ "." ] [ "_" ] version;
-    hash = "sha256-QetxCxny9elPetKuAsgKF0xTov1bNIRxi7gWhv6dYyU=";
+    hash = "sha256-kAo04onxVve3kCaM4h1APsjs3C4iePabkBFJeqvnPxo=";
   };
 
   nativeBuildInputs = [
