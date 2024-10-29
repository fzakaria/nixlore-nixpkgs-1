From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.0-1462 -> 2.0-1470
Date: Tue, 29 Oct 2024 14:24:57 +0000
Message-ID: <352121.patch.7c4fc35d7426@nixpkgs.nixlore.dev>
In-Reply-To: <352121@nixpkgs.nixlore.dev>
References: <352121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352121/commits/7c4fc35d7426d35b5734b0f23626b17604a92c09
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/roon-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
index 0fa88aa91a5e..cb78bb675310 100644
--- a/pkgs/servers/roon-server/default.nix
+++ b/pkgs/servers/roon-server/default.nix
@@ -15,7 +15,7 @@
 , stdenv
 }:
 let
-  version = "2.0-1462";
+  version = "2.0-1470";
   urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "0" ] version;
 in
 stdenv.mkDerivation {
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-irTDjT9oN0CdxFKAgcHbL2grJ702E6H+WtifGh0pf0E=";
+    hash = "sha256-esaxrSdvl1qUNfotOSs8Tj/AUg6hFpl23DGbji/uFO8=";
   };
 
   dontConfigure = true;
