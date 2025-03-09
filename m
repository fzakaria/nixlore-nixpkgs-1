From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moxide: 0.1.0 -> 0.2.0
Date: Sun, 09 Mar 2025 05:50:16 +0000
Message-ID: <388374.patch.6ee1752a91be@nixpkgs.nixlore.dev>
In-Reply-To: <388374@nixpkgs.nixlore.dev>
References: <388374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388374/commits/6ee1752a91be242aa4b75fd398d5998a631e8cf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moxide/package.nix b/pkgs/by-name/mo/moxide/package.nix
index 6be01477afd5..ac4bcca54a5f 100644
--- a/pkgs/by-name/mo/moxide/package.nix
+++ b/pkgs/by-name/mo/moxide/package.nix
@@ -5,15 +5,15 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "moxide";
-  version = "0.1.0";
+  version = "0.2.0";
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-xCiONML/3Rj6C4kPctwAFW5P+1IUZSNY966KWrXt2Fg=";
+  cargoHash = "sha256-nHp5KSU1mzsr3t8diREhs5fbxrJcJaEpciZNKCkmp5A=";
   src = fetchFromGitHub {
     owner = "dlurak";
     repo = "moxide";
     tag = "v${version}";
-    hash = "sha256-XYEcMaHqu84aKIcV0pQZXl4sIeH9BkRGA2gcwZveXCU=";
+    hash = "sha256-f3suE8Gz7V62+O1J3W+Ps2HhVCAhRmxRFfrB2Lc1Tz4=";
   };
 
   meta = {
