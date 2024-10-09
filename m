From: "tfw_e" <93735375+tfwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update unigine-sanctuary description
Date: Wed, 09 Oct 2024 16:49:15 +0000
Message-ID: <347542.patch.321bcab8a1b3@nixpkgs.nixlore.dev>
In-Reply-To: <347542@nixpkgs.nixlore.dev>
References: <347542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347542/commits/321bcab8a1b3cf15b3005b5a7a0776b0373dbadb
X-GitHub-Login: tfwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix unigine packages typos
---
 pkgs/applications/graphics/unigine-sanctuary/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
index 15565aa4083d..3607e5582861 100644
--- a/pkgs/applications/graphics/unigine-sanctuary/default.nix
+++ b/pkgs/applications/graphics/unigine-sanctuary/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec{
   dontUnpack = true;
 
   meta = {
-    description = "Unigine Heaven GPU benchmarking tool";
+    description = "Unigine Sanctuary GPU benchmarking tool";
     homepage = "https://benchmark.unigine.com/sanctuary";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
