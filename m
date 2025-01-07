From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] octoprint: remove with lib in meta
Date: Tue, 07 Jan 2025 17:59:17 +0000
Message-ID: <371870.patch.c02991aac38d@nixpkgs.nixlore.dev>
In-Reply-To: <371870@nixpkgs.nixlore.dev>
References: <371870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371870/commits/c02991aac38de8564945c7f94c3b3671ec2edb48
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/oc/octoprint/plugins.nix | 186 +++++++++++++-------------
 1 file changed, 93 insertions(+), 93 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 2dd462d4a487..1809a0339f6a 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -30,11 +30,11 @@ in
       sha256 = "1w6h4hia286lbz2gy33rslq02iypx067yqn413xcipb07ivhvdq7";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Changes the \"Motors off\" button in octoprint's control tab to issue an M84 command to allow compatibility with Repetier firmware Resources";
       homepage = "https://github.com/ntoff/OctoPrint-M84MotOff";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ stunkymonkey ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ stunkymonkey ];
     };
   };
 
@@ -50,11 +50,11 @@ in
       sha256 = "0ij3rvdwya1sbymwm5swlh2j4jagb6fal945g88zrzh5xf26hzjh";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Marlin auto bed leveling control, mesh correction, and z probe handling";
       homepage = "https://framagit.org/razer/Octoprint_ABL_Expert/";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ WhittlesJr ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ WhittlesJr ];
     };
   };
 
@@ -69,11 +69,11 @@ in
       sha256 = "sha256-6JcYvYgEmphp5zz4xZi4G0yTo4FCIR6Yh+MXYK7H7+w=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Displays 3D mesh of bed topography report";
       homepage = "https://github.com/jneilliii/OctoPrint-BedLevelVisualizer";
-      license = licenses.mit;
-      maintainers = with maintainers; [ lovesegfault ];
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ lovesegfault ];
     };
   };
 
@@ -88,11 +88,11 @@ in
       sha256 = "sha256-04OPa/RpM8WehUmOp195ocsAjAvKdVY7iD5ybzQO7Dg=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Plugin to display the estimated print cost for the loaded model";
       homepage = "https://github.com/OllisGit/OctoPrint-CostEstimation";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ stunkymonkey ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ stunkymonkey ];
     };
   };
 
@@ -107,11 +107,11 @@ in
       sha256 = "sha256-54siSmzgPlnCRpkpZhXU9theNQ3hqL3j+Ip4Ie2w2vA=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Plugin for slicing via Cura Legacy from within OctoPrint";
       homepage = "https://github.com/OctoPrint/OctoPrint-CuraEngineLegacy";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ gebner ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ gebner ];
     };
   };
 
@@ -126,11 +126,11 @@ in
       sha256 = "080prvfwggl4vkzyi369vxh1n8231hrl8a44f399laqah3dn5qw4";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Displays the job progress on the printer's display";
       homepage = "https://github.com/OctoPrint/OctoPrint-DisplayProgress";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ stunkymonkey ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ stunkymonkey ];
     };
   };
 
@@ -145,11 +145,11 @@ in
       sha256 = "sha256-hhHc2SPixZCPJzCP8enMMWNYaYbNZAU0lNSx1B0d++4=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "OctoPrint-Plugin that sends the current progress of a print via M117 command";
       homepage = "https://github.com/OllisGit/OctoPrint-DisplayLayerProgress";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ j0hax ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ j0hax ];
     };
   };
 
@@ -164,11 +164,11 @@ in
       sha256 = "03bc2zbffw4ksk8if90kxhs3179nbhb4xikp4f0adm3lrnvxkd3s";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Fixes the double temperature reporting from the Creality Ender-3 v2 printer";
       homepage = "https://github.com/SimplyPrint/OctoPrint-Creality2xTemperatureReportingFix";
-      license = licenses.mit;
-      maintainers = with maintainers; [ illustris ];
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ illustris ];
     };
   };
 
@@ -185,11 +185,11 @@ in
 
     propagatedBuildInputs = with super; [ pyserial  ];
 
-    meta = with lib; {
+    meta = {
       description = "Printer Firmware Updater";
       homepage = "https://github.com/OctoPrint/OctoPrint-FirmwareUpdater";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -204,11 +204,11 @@ in
       sha256 = "sha256-Z8twpj+gqgbiWWxNd9I9qflEAln5Obpb3cn34KwSc5A=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Open webcam in fullscreen mode";
       homepage = "https://github.com/BillyBlaze/OctoPrint-FullScreen";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -223,11 +223,11 @@ in
       sha256 = "sha256-1Sk2ri3DKW8q8VJ/scFjpRsz65Pwt8OEURP1k70aydE=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Edit gcode on OctoPrint";
       homepage = "https://github.com/ieatacid/OctoPrint-GcodeEditor";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ WhittlesJr ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ WhittlesJr ];
     };
   };
 
@@ -242,11 +242,11 @@ in
       sha256 = "sha256-3ay6iCxZk8QkFM/2Y14VTpPoxr6NXq14BFSHofn3q7I=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Displays GCode documentation for Marlin in the Octoprint terminal command line";
       homepage = "https://github.com/costas-basdekis/MarlinGcodeDocumentation";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ lovesegfault ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ lovesegfault ];
     };
   };
 
@@ -263,11 +263,11 @@ in
 
     propagatedBuildInputs = with super; [ paho-mqtt ];
 
-    meta = with lib; {
+    meta = {
       description = "Publish printer status MQTT";
       homepage = "https://github.com/OctoPrint/OctoPrint-MQTT";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ peterhoeg ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ peterhoeg ];
     };
   };
 
@@ -284,11 +284,11 @@ in
 
     propagatedBuildInputs = with super; [ jsonpath-ng ];
 
-    meta = with lib; {
+    meta = {
       description = "Enables Chamber temperature reporting via subscribing to an MQTT topic";
       homepage = "https://github.com/synman/OctoPrint-MqttChamberTemperature";
-      license = licenses.wtfpl;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.wtfpl;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -303,11 +303,11 @@ in
       sha256 = "sha256-ZPpTx+AadRffUb53sZbMUbCZa7xYGQW/5si7UB8mnVI=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Displays temperatures on navbar";
       homepage = "https://github.com/imrahil/OctoPrint-NavbarTemp";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -329,11 +329,11 @@ in
       distro
     ];
 
-    meta = with lib; {
+    meta = {
       description = "Monitor Octoprint-connected printers with Obico";
       homepage = "https://www.obico.io/";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -350,11 +350,11 @@ in
 
     propagatedBuildInputs = with super; [ pillow ];
 
-    meta = with lib; {
+    meta = {
       description = "OctoPod extension for OctoPrint";
       homepage = "https://github.com/gdombiak/OctoPrint-OctoPod";
-      license = licenses.asl20;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -380,11 +380,11 @@ in
       sed 's@"{}.{}".format(binary_base_name, machine)@"${marlin-calc}/bin/marlin-calc"@' -i */analyzers/analyze_progress.py
     '';
 
-    meta = with lib; {
+    meta = {
       description = "Better print time estimation for OctoPrint";
       homepage = "https://github.com/eyal0/OctoPrint-PrintTimeGenius";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ gebner ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ gebner ];
     };
   };
 
@@ -401,11 +401,11 @@ in
 
     propagatedBuildInputs = with super; [ psutil  ];
 
-    meta = with lib; {
+    meta = {
       description = "Plugin that extracts thumbnails from uploaded gcode files sliced by PrusaSlicer";
       homepage = "https://github.com/jneilliii/OctoPrint-PrusaSlicerThumbnails";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -429,11 +429,11 @@ in
       sed /RPi.GPIO/d -i requirements.txt
     '';
 
-    meta = with lib; {
+    meta = {
       description = "OctoPrint plugin to control ATX/AUX power supply";
       homepage = "https://github.com/kantlivelong/OctoPrint-PSUControl";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ gebner ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ gebner ];
     };
   };
 
@@ -450,11 +450,11 @@ in
 
     propagatedBuildInputs = with super; [ psutil  ];
 
-    meta = with lib; {
+    meta = {
       description = "Plugin to view the current CPU and RAM usage on your system";
       homepage = "https://github.com/Renaud11232/OctoPrint-Resource-Monitor";
-      license = licenses.mit;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -469,11 +469,11 @@ in
       sha256 = "sha256-MbP3cKa9FPElQ/M8ykYh9kVXl8hNvmGiCHDvjgWvm9k=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Simple plugin that add an emergency stop buton on NavBar of OctoPrint";
       homepage = "https://github.com/Sebclem/OctoPrint-SimpleEmergencyStop";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ WhittlesJr ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ WhittlesJr ];
     };
   };
 
@@ -488,11 +488,11 @@ in
       sha256 = "sha256-S7zjEbyo59OJpa7INCv1o4ybQ+Sy6a3EJ5AJ6wiBe1Y=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Simple stl viewer tab for OctoPrint";
       homepage = "https://github.com/jneilliii/Octoprint-STLViewer";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ abbradar ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ abbradar ];
     };
   };
 
@@ -509,11 +509,11 @@ in
 
     propagatedBuildInputs = with super; [ pillow ];
 
-    meta = with lib; {
+    meta = {
       description = "Plugin to send status messages and receive commands via Telegram messenger";
       homepage = "https://github.com/fabianonline/OctoPrint-Telegram";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ stunkymonkey ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ stunkymonkey ];
     };
   };
 
@@ -528,11 +528,11 @@ in
       sha256 = "sha256-om9IUSmxU8y0x8DrodW1EU/pilAN3+PbtYck6KfROEg=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Beautiful themes for OctoPrint";
       homepage = "https://github.com/birkbjo/OctoPrint-Themeify";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ lovesegfault ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ lovesegfault ];
     };
   };
 
@@ -547,11 +547,11 @@ in
       sha256 = "sha256-XS4m4KByScGTPfVE4kuRLw829gNE2CdM0RyhRqGGxyw=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Automatically deletes timelapses that are older than configured timeframe";
       homepage = "https://github.com/jneilliii/OctoPrint-TimelapsePurger";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ tri-ler ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ tri-ler ];
     };
   };
 
@@ -566,11 +566,11 @@ in
       sha256 = "10nxjrixg0i6n6x8ghc1ndshm25c97bvkcis5j9kmlkkzs36i2c6";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Show printers status in window title";
       homepage = "https://github.com/MoonshineSG/OctoPrint-TitleStatus";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ abbradar ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ abbradar ];
     };
   };
 
@@ -585,11 +585,11 @@ in
       sha256 = "sha256-PNDCjY7FhfnwK7Nd86el9ZQ00G4uMANH2Sk080iMYXw=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Touch friendly interface for a small TFT module or phone for OctoPrint";
       homepage = "https://github.com/BillyBlaze/OctoPrint-TouchUI";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ gebner ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ gebner ];
     };
   };
 
@@ -604,11 +604,11 @@ in
       sha256 = "sha256-6r5jJDSR0DxlDQ/XWmQgYUgeL1otNNBnwurX7bbcThg=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Plugin for a better integration of Klipper into OctoPrint";
       homepage = "https://github.com/AliceGrey/OctoprintKlipperPlugin";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [ lovesegfault ];
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ lovesegfault ];
     };
   };
 
@@ -637,11 +637,11 @@ in
 
     propagatedBuildInputs = with super; [ awesome-slugify setuptools pillow sarge six pillow psutil file-read-backwards ];
 
-    meta = with lib; {
+    meta = {
       description = "Stabilized timelapses for Octoprint";
       homepage = "https://github.com/FormerLurker/OctoLapse";
-      license = licenses.agpl3Plus;
-      maintainers = with maintainers; [ illustris j0hax ];
+      license = lib.licenses.agpl3Plus;
+      maintainers = with lib.maintainers; [ illustris j0hax ];
       # requires pillow >=6.2.0,<7.0.0
       broken = true;
     };
@@ -658,11 +658,11 @@ in
       sha256 = "sha256-hLHT3Uze/6PlOCEICVZ2ieFTyXgcqCvgHOlIIEquujg=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Dashboard for Octoprint";
       homepage = "https://github.com/StefanCohen/OctoPrint-Dashboard";
-      license = licenses.agpl3Plus;
-      maintainers = with maintainers; [ j0hax ];
+      license = lib.licenses.agpl3Plus;
+      maintainers = with lib.maintainers; [ j0hax ];
     };
   };
 } // lib.optionalAttrs config.allowAliases {
