From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrpath: 0.17 -> 0.18
Date: Tue, 03 Dec 2024 08:08:19 +0000
Message-ID: <361368.patch.38380599b102@nixpkgs.nixlore.dev>
In-Reply-To: <361368@nixpkgs.nixlore.dev>
References: <361368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361368/commits/38380599b102d218a37090c0baf18a67085a8829
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
