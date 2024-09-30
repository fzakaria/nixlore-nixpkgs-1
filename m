From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readarr: 0.3.32.2587 -> 0.4.0.2634
Date: Mon, 30 Sep 2024 07:11:59 +0000
Message-ID: <345442.patch.5c38e6c5a1bb@nixpkgs.nixlore.dev>
In-Reply-To: <345442@nixpkgs.nixlore.dev>
References: <345442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345442/commits/5c38e6c5a1bb03b0fcf53ba5091eab959df6c21e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/readarr/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
index 3a67b592fcc3..fbcc280da51f 100644
--- a/pkgs/servers/readarr/default.nix
+++ b/pkgs/servers/readarr/default.nix
@@ -8,13 +8,13 @@ let
     x86_64-darwin = "x64";
   }."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   hash = {
-    x64-linux_hash = "sha256-qvq4Ivv9AKIljEwdMMKWjy5vZnZ4LPd0gxUUIHcEP7E=";
-    arm64-linux_hash = "sha256-MNJOIDNT+3ZZP7sTnTdiDFG+Q+42dUvEj6pGZ3LLS/4=";
-    x64-osx_hash = "sha256-DKPllZhtebuOfYrJVfhxfhPcoXSnozD2VM6+NP3azus=";
+    x64-linux_hash = "sha256-Lu+troEP/Y1Lu4OZHh0XiaE8+FVXKmO3oDw67gldQp8=";
+    arm64-linux_hash = "sha256-g4y8oUBwG8FRSyHWCLdpy7Sx3yHc8QJFDxU7gwdePhQ=";
+    x64-osx_hash = "sha256-lDDjJek+Jz1WCWx8RtbFJFc1wn5X1yBN79d1WESEiow=";
   }."${arch}-${os}_hash";
 in stdenv.mkDerivation rec {
   pname = "readarr";
-  version = "0.3.32.2587";
+  version = "0.4.0.2634";
 
   src = fetchurl {
     url = "https://github.com/Readarr/Readarr/releases/download/v${version}/Readarr.develop.${version}.${os}-core-${arch}.tar.gz";
