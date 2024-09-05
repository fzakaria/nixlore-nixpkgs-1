From: "Kier Davis" <me@kierdavis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove kierdavis
Date: Thu, 05 Sep 2024 21:14:56 +0000
Message-ID: <339910.patch.3732e94603ad@nixpkgs.nixlore.dev>
In-Reply-To: <339910@nixpkgs.nixlore.dev>
References: <339910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339910/commits/3732e94603adee495be0bc455fb3b5e38893398a
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                       | 6 ------
 nixos/modules/services/computing/boinc/client.nix     | 2 +-
 pkgs/applications/graphics/unigine-valley/default.nix | 2 +-
 pkgs/development/tools/modd/default.nix               | 2 +-
 pkgs/games/freesweep/default.nix                      | 2 +-
 pkgs/games/pysolfc/default.nix                        | 2 +-
 pkgs/os-specific/linux/intel-ocl/default.nix          | 2 +-
 pkgs/tools/security/hashcat/default.nix               | 2 +-
 pkgs/tools/security/pius/default.nix                  | 2 +-
 9 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 958948d62b19..36238b2d3581 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10868,12 +10868,6 @@
     githubId = 8798449;
     name = "kidsan";
   };
-  kierdavis = {
-    email = "kierdavis@gmail.com";
-    github = "kierdavis";
-    githubId = 845652;
-    name = "Kier Davis";
-  };
   kiike = {
     email = "me@enric.me";
     github = "kiike";
diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
index f5d7ab8d8cb2..f22e6360e0fd 100644
--- a/nixos/modules/services/computing/boinc/client.nix
+++ b/nixos/modules/services/computing/boinc/client.nix
@@ -108,6 +108,6 @@ in
     };
 
     meta = {
-      maintainers = with lib.maintainers; [kierdavis];
+      maintainers = with lib.maintainers; [ ];
     };
   }
diff --git a/pkgs/applications/graphics/unigine-valley/default.nix b/pkgs/applications/graphics/unigine-valley/default.nix
index ff6f30b6c5e9..b64f136629ed 100644
--- a/pkgs/applications/graphics/unigine-valley/default.nix
+++ b/pkgs/applications/graphics/unigine-valley/default.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation rec {
     homepage = "https://unigine.com/products/benchmarks/valley/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree; # see also: $out/$instPath/documentation/License.pdf
-    maintainers = [ lib.maintainers.kierdavis ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" "i686-linux" ];
     mainProgram = "valley";
   };
diff --git a/pkgs/development/tools/modd/default.nix b/pkgs/development/tools/modd/default.nix
index af05842a252d..23116255c0de 100644
--- a/pkgs/development/tools/modd/default.nix
+++ b/pkgs/development/tools/modd/default.nix
@@ -20,6 +20,6 @@ buildGoModule rec {
     mainProgram = "modd";
     homepage = "https://github.com/cortesi/modd";
     license = licenses.mit;
-    maintainers = with maintainers; [ kierdavis ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/games/freesweep/default.nix b/pkgs/games/freesweep/default.nix
index 6013f17a03a7..5e658947e803 100644
--- a/pkgs/games/freesweep/default.nix
+++ b/pkgs/games/freesweep/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     mainProgram = "freesweep";
     homepage = "https://github.com/rwestlund/freesweep";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ kierdavis ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
index cff2915093e5..8d63aaed9488 100644
--- a/pkgs/games/pysolfc/default.nix
+++ b/pkgs/games/pysolfc/default.nix
@@ -106,6 +106,6 @@ python311Packages.buildPythonApplication rec {
     mainProgram = "pysol.py";
     homepage = "https://pysolfc.sourceforge.io";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ kierdavis ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/os-specific/linux/intel-ocl/default.nix b/pkgs/os-specific/linux/intel-ocl/default.nix
index b1451421d69b..3b83b16cb09e 100644
--- a/pkgs/os-specific/linux/intel-ocl/default.nix
+++ b/pkgs/os-specific/linux/intel-ocl/default.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation rec {
     homepage = "https://software.intel.com/en-us/articles/opencl-drivers";
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = [ lib.maintainers.kierdavis ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
index dc3a5390da3c..55201b3d8483 100644
--- a/pkgs/tools/security/hashcat/default.nix
+++ b/pkgs/tools/security/hashcat/default.nix
@@ -81,6 +81,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://hashcat.net/hashcat/";
     license     = licenses.mit;
     platforms   = platforms.unix;
-    maintainers = with maintainers; [ felixalbrigtsen kierdavis zimbatm ];
+    maintainers = with maintainers; [ felixalbrigtsen zimbatm ];
   };
 }
diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index aa9687ba3a41..4fedf054a387 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -36,6 +36,6 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl2Only;
 
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
-    maintainers = with lib.maintainers; [ kierdavis ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
