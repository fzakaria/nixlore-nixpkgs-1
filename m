From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwsman: 2.7.2 -> 2.8.0
Date: Sat, 07 Dec 2024 02:09:59 +0000
Message-ID: <362651.patch.aec67970cdc0@nixpkgs.nixlore.dev>
In-Reply-To: <362651@nixpkgs.nixlore.dev>
References: <362651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362651/commits/aec67970cdc0f0529f76e9c9b060792288a58ffa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openwsman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openwsman/package.nix b/pkgs/by-name/op/openwsman/package.nix
index a12abd5db557..7ebfeb4bbacb 100644
--- a/pkgs/by-name/op/openwsman/package.nix
+++ b/pkgs/by-name/op/openwsman/package.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openwsman";
-  version = "2.7.2";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner  = "Openwsman";
     repo   = "openwsman";
     rev    = "v${version}";
-    sha256 = "sha256-CH2pqWs64Dznim3IljmsthKEQfACVlaAKQ/07MgryHo=";
+    sha256 = "sha256-P4N0GRQpaxsWku/KCd/U2tzo2vJJk7iIWg4Cf8XzW10=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
