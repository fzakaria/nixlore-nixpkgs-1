From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-tweaks: unstable-2024-04-02 -> unstable-2024-04-08
Date: Tue, 09 Apr 2024 12:02:49 +0000
Message-ID: <302819.patch.5fdae1e34877@nixpkgs.nixlore.dev>
In-Reply-To: <302819@nixpkgs.nixlore.dev>
References: <302819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302819/commits/5fdae1e34877af014248eb434526d032cebb7af4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-tweaks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-tweaks/package.nix b/pkgs/by-name/la/labwc-tweaks/package.nix
index fee334974a27..34b9d1f22a93 100644
--- a/pkgs/by-name/la/labwc-tweaks/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-tweaks";
-  version = "unstable-2024-04-02";
+  version = "unstable-2024-04-08";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-tweaks";
-    rev = "a1a3cfaefd1908de8752d0d6d6b7170b04ee075c";
-    hash = "sha256-uvUsoqiQBuNMBQWAxl/tCIvWsEYmZ4dQ31TrznI/XcA=";
+    rev = "0983b0fdb5865e7593bb8d06acb828fbc2a68cda";
+    hash = "sha256-u/Wbl7G0QY4DzHBNYSUln/V77+GiFZ4DaiGmT5H5/6o=";
   };
 
   nativeBuildInputs = [
