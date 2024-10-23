From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solax_modbus: 2024.10.3 -> 2024.10.4
Date: Wed, 23 Oct 2024 09:32:16 +0000
Message-ID: <350677.patch.3aeec708bfbe@nixpkgs.nixlore.dev>
In-Reply-To: <350677@nixpkgs.nixlore.dev>
References: <350677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350677/commits/3aeec708bfbe0831ac685112ae61528f69ebd2b7
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wills106/homeassistant-solax-modbus/releases/tag/2024.10.4
---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index 52ee2d92eccd..4db100a94f9a 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2024.10.3";
+  version = "2024.10.4";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     rev = "refs/tags/${version}";
-    hash = "sha256-6XLXCD7ItTGCRN9XQUetZfZBuMbFEmho6IOyFs4m0ek=";
+    hash = "sha256-EeFDUxZ7/W5Ng+d56mOCeRntga0uU55OQsaPWzM/bcY=";
   };
 
   dependencies = [ pymodbus ];
