From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2025.72.142645 -> 2025.114.149890
Date: Thu, 24 Apr 2025 12:49:14 +0000
Message-ID: <401440.patch.32dba7af3048@nixpkgs.nixlore.dev>
In-Reply-To: <401440@nixpkgs.nixlore.dev>
References: <401440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401440/commits/32dba7af3048a4a877fed2f19de59f199afa32f5
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 02003ad40937..60756975e8e4 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2025.72.142645";
+  version = "2025.114.149850";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-8NIaPj6q2wPq908ZQt4Dihb0ffcc/pccrQD6lonsehc=";
+    hash = "sha256-rsV05HuGPrY6sNWP8JRaniwaj8Bn2V2Dk7yXX7gibFs=";
   };
 
   buildInputs = [
