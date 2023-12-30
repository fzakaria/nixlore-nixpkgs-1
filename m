From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] yourkit-java: 2023.9-b103 -> 2023.9-b107
Date: Sat, 30 Dec 2023 23:21:35 +0000
Message-ID: <277811.patch.7142e28c8b37@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/7142e28c8b3735f659ea8d320d1329e40ddb6cb0
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yourkit-java/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
index e2763df5463b..990f43fe32f7 100644
--- a/pkgs/by-name/yo/yourkit-java/package.nix
+++ b/pkgs/by-name/yo/yourkit-java/package.nix
@@ -14,7 +14,7 @@ let
             else if system == "aarch64=linux" then "arm64"
             else throw "Unsupported system";
 
-  version = "2023.9-b103";
+  version = "2023.9-b107";
 
   desktopItem = makeDesktopItem {
     name = "YourKit Java Profiler";
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://download.yourkit.com/yjp/${vPath version}/YourKit-JavaProfiler-${version}-${arch}.zip";
-    hash = "sha256-fJk39cQEU924FViCwTcISIyhiwJEviVeqxLiNQifRis=";
+    hash = "sha256-vlYmGAp8wURcNN+0Qxj+fWjLXwkAgkRnRdUMvg2TM+k=";
   };
 
   nativeBuildInputs = [ copyDesktopItems imagemagick ];
