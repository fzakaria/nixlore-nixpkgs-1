From: "tfw_e" <93735375+tfwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update unigine-tropics description
Date: Wed, 09 Oct 2024 16:49:14 +0000
Message-ID: <347542.patch.a349a0dc38f0@nixpkgs.nixlore.dev>
In-Reply-To: <347542@nixpkgs.nixlore.dev>
References: <347542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347542/commits/a349a0dc38f0989dcd3a3e47f38de52588e8d422
X-GitHub-Login: tfwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unigine package typos
---
 pkgs/applications/graphics/unigine-tropics/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
index 6053db7a3f6e..4ff084870884 100644
--- a/pkgs/applications/graphics/unigine-tropics/default.nix
+++ b/pkgs/applications/graphics/unigine-tropics/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
   dontUnpack = true;
 
   meta = {
-    description = "Unigine Heaven GPU benchmarking tool";
+    description = "Unigine Tropics GPU benchmarking tool";
     homepage = "https://benchmark.unigine.com/tropics";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
