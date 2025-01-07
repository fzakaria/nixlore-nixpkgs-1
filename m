From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] eclipse: remove with lib in meta
Date: Tue, 07 Jan 2025 17:59:16 +0000
Message-ID: <371870.patch.c169308100c5@nixpkgs.nixlore.dev>
In-Reply-To: <371870@nixpkgs.nixlore.dev>
References: <371870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371870/commits/c169308100c5c53e629ac83334e30d4473bfc968
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/editors/eclipse/plugins.nix | 240 +++++++++---------
 1 file changed, 120 insertions(+), 120 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 3ab4107eb206..e5d2251c022d 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -130,12 +130,12 @@ rec {
       sha256 = "1cn64xj2bm69vnn9db2xxh6kq148v83w5nx3183mrqb59ym3v9kf";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/tobiasmelcher/EclipseAceJump";
       description = "Provides fast jumps to text based on initial letter";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.mit;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.mit;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -153,12 +153,12 @@ rec {
       sha256 = "1j42l0xxzs89shqkyn91lb0gia10mifzy0i73c3n7gj7sv2ddbjq";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://mihai-nita.net/java/#ePluginAEC";
       description = "Adds support for ANSI escape sequences in the Eclipse console";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -176,12 +176,12 @@ rec {
       cp -v $src $dropinDir/${name}.jar
     '';
 
-    meta = with lib; {
+    meta = {
       description = "Powerful parser generator for processing structured text or binary files";
       homepage = "https://www.antlr.org/";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.bsd3;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.bsd3;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -199,12 +199,12 @@ rec {
       cp -v $src $dropinDir/${name}.jar
     '';
 
-    meta = with lib; {
+    meta = {
       description = "Powerful parser generator for processing structured text or binary files";
       homepage = "https://www.antlr.org/";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.bsd3;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.bsd3;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -222,12 +222,12 @@ rec {
       sha256 = "1ip8dk92ka7bczw1bkbs3zkclmwr28ds5q1wrzh525wb70x8v6fi";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/iloveeclipse/plugins";
       description = "Adds new tools to the context menu of text-based editors";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -245,12 +245,12 @@ rec {
       sha256 = "1n2rzybfcwp3ss2qi0fhd8vm38vdwav8j837lqiqlfcnvzwsk86m";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/cypher256/eclipse-encoding-plugin";
       description = "Show file encoding and line ending for the active editor in the eclipse status bar";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -268,12 +268,12 @@ rec {
       sha256 = "1bx860k4haqcnhy8825kn4df0pyzd680qbnvjmxfrlxrqhr66fbb";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/iloveeclipse/plugins";
       description = "Shows disassembled bytecode of current java editor or class file";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.bsd2;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.bsd2;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -288,13 +288,13 @@ rec {
       hash = "sha256-39AoB5cKRQMFpRaOlrTEsyEKZYVqdTp1tMtlaDjjZ84=";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://eclipse.org/cdt/";
       description = "C/C++ development tooling";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
-      maintainers = [ maintainers.bjornfor ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.bjornfor ];
     };
   };
 
@@ -308,12 +308,12 @@ rec {
       sha256 = "07fymk705x4mwq7vh2i6frsf67jql4bzrkdzhb4n74zb0g1dib60";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://eclipse-cs.sourceforge.net/";
       description = "Checkstyle integration into the Eclipse IDE";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.lgpl21;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.lgpl21;
+      platforms = lib.platforms.all;
     };
 
   };
@@ -332,12 +332,12 @@ rec {
       sha256 = "0wz61909bhqwzpqwll27ia0cn3anyp81haqx3rj1iq42cbl42h0y";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "http://eclipsecolorthemes.org/";
       description = "Plugin to switch color themes conveniently and without side effects";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -365,12 +365,12 @@ rec {
 
     propagatedBuildInputs = [ zest ];
 
-    meta = with lib; {
+    meta = {
       homepage = "http://www2.cs.tum.edu/projects/cup/eclipse.php";
       description = "IDE for developing CUP based parsers";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      platforms = platforms.all;
-      maintainers = [ maintainers.romildo ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.romildo ];
     };
   };
 
@@ -391,11 +391,11 @@ rec {
       '';
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://www.drools.org/";
       description = "Drools is a Business Rules Management System (BRMS) solution";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
     };
   };
 
@@ -409,12 +409,12 @@ rec {
       sha256 = "0w1kwcjh45p7msv5vpc8i6dsqwrnfmjama6vavpnxlji56jd3c43";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://www.eclemma.org/";
       description = "EclEmma is a free Java code coverage tool for Eclipse";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -432,12 +432,12 @@ rec {
       sha256 = "10p3mrbp9wi6jhlmmc23qv7frh605a23pqsc7w96569bsfb5wa8q";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "http://findbugs.sourceforge.net/";
       description = "Plugin that uses static analysis to look for bugs in Java code";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -451,10 +451,10 @@ rec {
       stripRoot = false;
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/ddekany/jbosstools-freemarker";
       description = "Plugin that provides an editor for Apache FreeMarker files";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     };
   };
 
@@ -468,13 +468,13 @@ rec {
       sha256 = "sha256-0wHRIls48NGDQzD+wuX79Thgiax+VVYVPJw2Z6NEzsg=";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/eclipse-embed-cdt/eclipse-plugins";
       description = "Embedded C/C++ Development Tools (formerly GNU MCU/ARM Eclipse)";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl20;
-      platforms = platforms.all;
-      maintainers = [ maintainers.bjornfor ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl20;
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.bjornfor ];
     };
   };
   gnuarmeclipse = embed-cdt; # backward compat alias, added 2022-11-04
@@ -530,12 +530,12 @@ rec {
 
     propagatedBuildInputs = [ antlr-runtime_4_7 ];
 
-    meta = with lib; {
+    meta = {
       description = "Adds support for JSON files to Eclipse";
       homepage = "https://github.com/boothen/Json-Eclipse-Plugin";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -553,12 +553,12 @@ rec {
       sha256 = "0qdzlqcjcm2i4mwhmcdml0am83z1dayrcmf37ji7vmw6iwdk1xmp";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/angelozerr/jdt-codemining";
       description = "Provides JDT Java CodeMining";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -578,12 +578,12 @@ rec {
       '';
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/RustDT";
       description = "Rust development tooling";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -596,12 +596,12 @@ rec {
       sha256 = "13xgx2rwlll0l4bs0g6gyvrx5gcc0125vzn501fdj0wv2fqxn5lw";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "http://scala-ide.org/";
       description = "Scala IDE for Eclipse";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.bsd3;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.bsd3;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -615,12 +615,12 @@ rec {
       sha256 = "0aanqwx3gy1arpbkqd846381hiy6272lzwhfjl94x8jhfykpqqbj";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://spotbugs.github.io/";
       description = "Plugin that uses static analysis to look for bugs in Java code";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.lgpl21;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.lgpl21;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -638,12 +638,12 @@ rec {
       sha256 = "1j4zw6392q3q6z3pcy803k3g0p220gk1x19fs99p0rmmdz83lc8d";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://testng.org/doc/";
       description = "Eclipse plugin for the TestNG testing framework";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -660,13 +660,13 @@ rec {
       sha256 = "0nyirf6km97q211cxfy01kidxac20m8ba3kk9xj73ykrhsk3cxjp";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/vrapper/vrapper";
       description = "Wrapper to provide a Vim-like input scheme for moving around and editing text";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.gpl3;
-      platforms = platforms.all;
-      maintainers = [ maintainers.stumoss ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.gpl3;
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.stumoss ];
     };
   };
 
@@ -684,12 +684,12 @@ rec {
       sha256 = "1wpyw4z28ka60z36f8m71kz1giajcm26wb9bpv18sjiqwdgx9v0z";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/oyse/yedit";
       description = "YAML editor plugin for Eclipse";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.epl10;
-      platforms = platforms.all;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.epl10;
+      platforms = lib.platforms.all;
     };
   };
 
@@ -702,12 +702,12 @@ rec {
       sha256 = "01scn7cmcrjcp387spjm8ifgwrwwi77ypildandbisfvhj3qqs7m";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://www.eclipse.org/gef/zest/";
       description = "Eclipse Visualization Toolkit";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      platforms = platforms.all;
-      maintainers = [ maintainers.romildo ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.romildo ];
     };
   };
 
@@ -725,13 +725,13 @@ rec {
       hash = "sha256-lhwFwdMDwCIUrQjdWfe5ZSutCIsKtZSBT6FWthUipdk=";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://ant.apache.org/ivy/ivyde/index.html";
       description = "Plugin which integrates Apache Ivy's dependency management";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
-      platforms = platforms.all;
-      maintainers = [ maintainers.r3dl3g ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.r3dl3g ];
     };
   };
 
@@ -749,17 +749,17 @@ rec {
       hash = "sha256-qjTvn1j7viSfzLkWnYjyS9Pj2ExqsiFGLzot3+oB0Tw=";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://ant.apache.org/ivy/ivyde/index.html";
       description = "Graph viewer of the resolved dependencies";
       longDescription = ''
         Apache IvyDE Resolve Visualizer is an optional dependency of Apache IvyDE since
         it requires additional plugins to be installed (Zest).
       '';
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
-      platforms = platforms.all;
-      maintainers = [ maintainers.r3dl3g ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.r3dl3g ];
     };
   };
 
@@ -777,13 +777,13 @@ rec {
       sha256 = "9e8ea20480cf73d0f0f3fb032d263c7536b24fd2eef71beb7d62af4e065f9ab5";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://ant.apache.org/ivy/index.html";
       description = "Popular dependency manager focusing on flexibility and simplicity";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
-      platforms = platforms.all;
-      maintainers = [ maintainers.r3dl3g ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.r3dl3g ];
     };
   };
 
@@ -801,13 +801,13 @@ rec {
       sha256 = "9e8ea20480cf73d0f0f3fb032d263c7536b24fd2eef71beb7d62af4e065f9ab5";
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://ant.apache.org/ivy/ivyde/index.html";
       description = "Ant Tasks integrated into Eclipse's Ant runtime";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
-      platforms = platforms.all;
-      maintainers = [ maintainers.r3dl3g ];
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.r3dl3g ];
     };
   };
 }
