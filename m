From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nixos/home-assistant: update component hardening lists
Date: Sat, 07 Sep 2024 04:02:47 +0000
Message-ID: <340251.patch.2e4bf3f90c07@nixpkgs.nixlore.dev>
In-Reply-To: <340251@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251/commits/2e4bf3f90c074e71cbd1ccff2c11caada4134e7c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/home-automation/home-assistant.nix     | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 33f1c3ff5e20..ecf456a8c80c 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -607,12 +607,14 @@ in {
           "inkbird"
           "improv_ble"
           "keymitt_ble"
-          "leaone-ble"
+          "ld2410_ble"
+          "leaone"
           "led_ble"
           "medcom_ble"
           "melnor"
           "moat"
           "mopeka"
+          "motionblinds_ble"
           "oralb"
           "private_ble_device"
           "qingping"
@@ -646,25 +648,34 @@ in {
           # mostly the ones using config flows already.
           "acer_projector"
           "alarmdecoder"
+          "aurora_abb_powerone"
           "blackbird"
+          "bryant_evolution"
+          "crownstone"
           "deconz"
           "dsmr"
           "edl21"
           "elkm1"
           "elv"
           "enocean"
+          "homeassistant_hardware"
+          "homeassistant_yellow"
           "firmata"
           "flexit"
           "gpsd"
           "insteon"
           "kwb"
           "lacrosse"
+          "landisgyr_heat_meter"
           "modbus"
           "modem_callerid"
           "mysensors"
           "nad"
           "numato"
+          "nut"
+          "opentherm_gw"
           "otbr"
+          "rainforst_raven"
           "rflink"
           "rfxtrx"
           "scsgate"
