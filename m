From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] home-assistant-custom-components.awtrix: 2024-05-26 -> 0.3.21
Date: Thu, 12 Dec 2024 02:16:09 +0000
Message-ID: <364426.patch.64dd5c39166f@nixpkgs.nixlore.dev>
In-Reply-To: <364426@nixpkgs.nixlore.dev>
References: <364426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364426/commits/64dd5c39166f95cb477625b769798f43cd2617f8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/awtrix/package.nix    | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/awtrix/package.nix b/pkgs/servers/home-assistant/custom-components/awtrix/package.nix
index 0821e4645afe..afe9a0c71c88 100644
--- a/pkgs/servers/home-assistant/custom-components/awtrix/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/awtrix/package.nix
@@ -8,13 +8,14 @@
 buildHomeAssistantComponent rec {
   owner = "10der";
   domain = "awtrix";
-  version = "unstable-2024-05-26";
+  version = "0.3.21";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-custom_components-awtrix";
-    rev = "329d8eec28478574b9f34778f96b5768f30be2ab";
-    hash = "sha256-ucSaQWMS6ZwXHnw5Ct/STxpl1JjBRua3edrLvBAsdyw=";
+    # https://github.com/10der/homeassistant-custom_components-awtrix/issues/9
+    rev = "8180cef7b1837e85115ef7ece553e39b0f94ff4d";
+    hash = "sha256-D/RXi7nX+xqFs5Dvu1pwomQWCJ8PJhc1H3wsAgBhRMQ=";
   };
 
   dependencies = [
