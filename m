From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archi: 5.3.0 -> 5.4.3
Date: Mon, 16 Sep 2024 07:48:47 +0000
Message-ID: <342229.patch.cb14281e1127@nixpkgs.nixlore.dev>
In-Reply-To: <342229@nixpkgs.nixlore.dev>
References: <342229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342229/commits/cb14281e112718ca7b05060bc540684f2d5f82f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/archi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index b5328e7fab28..500edebad94c 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -13,20 +13,20 @@
 
 stdenv.mkDerivation rec {
   pname = "Archi";
-  version = "5.3.0";
+  version = "5.4.3";
 
   src = {
     "x86_64-linux" = fetchurl {
       url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Linux64-${version}.tgz";
-      hash = "sha256-ngO3YFCChsnefxdxtR00Dy736K2GYnTEYI4vKWLnPsw=";
+      hash = "sha256-95pm7WMzc25Gbtc73k+z8AJywJg6i6+/YTsx1DaA7sc=";
     };
     "x86_64-darwin" = fetchurl {
       url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-${version}.dmg";
-      hash = "sha256-dL1c7IrbDMY/WbijQh1dCmCrRQQhj4fjGN+6m19OjO0=";
+      hash = "sha256-Y97wMwza0jR6cxWqnUIjQBvstLtz78QhRA84eQKqk4c=";
     };
     "aarch64-darwin" = fetchurl {
       url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-Silicon-${version}.dmg";
-      hash = "sha256-iczIUm1LCAjYKOyHXbFCgb+zoUxxATSOVkB8Ldk7pxQ=";
+      hash = "sha256-Wd3OXMWufs03RyhUkkvoMKG2wI1q40MWaTTkrzio4Is=";
     };
   }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
