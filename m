From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrpath: 0.17 -> 0.18
Date: Tue, 03 Dec 2024 18:45:06 +0000
Message-ID: <361519.patch.6c3e1486bae4@nixpkgs.nixlore.dev>
In-Reply-To: <361519@nixpkgs.nixlore.dev>
References: <361519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361519/commits/6c3e1486bae4bff7b577e472352e8d66be439dfc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 256e947ef141828887e2f7cbadaf14e9b43a65c6)
---
 pkgs/by-name/ch/chrpath/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chrpath/package.nix b/pkgs/by-name/ch/chrpath/package.nix
index f4dc6d9148be..6116eb7d4679 100644
--- a/pkgs/by-name/ch/chrpath/package.nix
+++ b/pkgs/by-name/ch/chrpath/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "chrpath";
-  version = "0.17";
+  version = "0.18";
 
   src = fetchurl {
     url = "https://codeberg.org/pere/chrpath/archive/release-${version}.tar.gz";
-    hash = "sha256-Sh2syR9OrxyMP3Z/2IHrH+OlCaINBii/l2DZCsEkvQw=";
+    hash = "sha256-8JxJ8GGGYMoR/G2VgN3ekExyJNTG0Pby0fm83JECyao=";
   };
 
   nativeBuildInputs = [
