From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] home-assistant-custom-components.ntfy: 1.2.0-pre.1 -> 1.2.0-pre.2
Date: Thu, 03 Apr 2025 21:35:26 +0000
Message-ID: <395862.patch.6c7a3729e028@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/6c7a3729e028f8104b03e7f4166821460497fe4b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hbrennhaeuser/homeassistant_integration_ntfy/compare/v1.2.0-pre.1...v1.2.0-pre.2
---
 .../servers/home-assistant/custom-components/ntfy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
index fdc34a3f679f..20468ad516e8 100644
--- a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hbrennhaeuser";
   domain = "ntfy";
-  version = "1.2.0-pre.1";
+  version = "1.2.0-pre.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant_integration_ntfy";
     rev = "v${version}";
-    hash = "sha256-cdqO8fwaEZzAEa7aVjV00OQYnmx0vJZqz7Nd9+MUHN8=";
+    hash = "sha256-ydWZ4ApYQ9kyMA5A2OGXG323/7H3fa2XPiOAFBZNM30=";
   };
 
   dependencies = [
