From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2024.98.119300 -> 2024.219.127423
Date: Tue, 06 Aug 2024 11:08:26 +0000
Message-ID: <332694.patch.7ef43dc1a6c6@nixpkgs.nixlore.dev>
In-Reply-To: <332694@nixpkgs.nixlore.dev>
References: <332694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332694/commits/7ef43dc1a6c6f477a64d75f73e8511db5f16ecbb
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/twingate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
index 9537ab4c1784..9f7fd6902c7d 100644
--- a/pkgs/applications/networking/twingate/default.nix
+++ b/pkgs/applications/networking/twingate/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2024.98.119300";
+  version = "2024.219.127389";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-N0cabYHaF5H1EeriQRQL7bN5UM85oOGrm9pxGr1AlEk=";
+    hash = "sha256-lqS/3kKLEUfMAl7kWiJK+5zNAWOQqjEyfqMxf/tR9eY=";
   };
 
   buildInputs = [
