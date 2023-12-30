From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] yourkit-java: refine meta info
Date: Sat, 30 Dec 2023 23:21:23 +0000
Message-ID: <277811.patch.7ea650ca3f44@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/7ea650ca3f446459bd6c1046ddf4eaaf885fc925
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yourkit-java/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
index ccc55fe3dd58..2a9cd4b4f43a 100644
--- a/pkgs/development/tools/yourkit-java/default.nix
+++ b/pkgs/development/tools/yourkit-java/default.nix
@@ -31,9 +31,10 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://www.yourkit.com";
-    description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms.";
+    description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
     license = licenses.unfree;
     maintainers = with maintainers; [ herberteuler ];
     platforms = platforms.linux;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
   };
 }
