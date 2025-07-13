From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.lednetwf_ble: 0.0.14.2 -> 0.0.15
Date: Sun, 13 Jul 2025 19:21:43 +0000
Message-ID: <424890.patch.e9e1be0d9731@nixpkgs.nixlore.dev>
In-Reply-To: <424890@nixpkgs.nixlore.dev>
References: <424890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424890/commits/e9e1be0d97319d30c8f272a48b10b5657b3c8a62
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/lednetwf_ble/package.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
index 33b57159f978..4b880705dbc9 100644
--- a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 let
-  version = "0.0.14.2";
+  version = "0.0.15";
 in
 buildHomeAssistantComponent {
   owner = "8none1";
@@ -18,8 +18,8 @@ buildHomeAssistantComponent {
   src = fetchFromGitHub {
     owner = "8none1";
     repo = "lednetwf_ble";
-    tag = "v.${version}";
-    hash = "sha256-FgLUBCIYsmvrU8auraFVJ+hnl/p6KHpEeIWMT4KGJBM=";
+    tag = "v${version}";
+    hash = "sha256-Ir3a6mr9OmBiiHRJktrv6HirHcVzKhc730aq6lynTmg=";
   };
 
   dependencies = [
@@ -36,7 +36,7 @@ buildHomeAssistantComponent {
   meta = {
     description = "Home Assistant custom integration for LEDnetWF devices";
     homepage = "https://github.com/8none1/lednetwf_ble";
-    changelog = "https://github.com/8none1/lednetwf_ble/releases/tag/v.${version}";
+    changelog = "https://github.com/8none1/lednetwf_ble/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ blenderfreaky ];
   };
