From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.garmin_connect: Add dmadisetti as maintainer
Date: Sat, 31 Aug 2024 08:05:34 +0000
Message-ID: <338572.patch.c2408d4c8276@nixpkgs.nixlore.dev>
In-Reply-To: <338572@nixpkgs.nixlore.dev>
References: <338572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338572/commits/c2408d4c827636f5b92b357b8522998e1b40db17
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../custom-components/garmin_connect/default.nix             | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
index 0c288decc012..1ad5adfbd3bc 100644
--- a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
@@ -26,7 +26,10 @@ buildHomeAssistantComponent {
   meta = with lib; {
     description = "The Garmin Connect integration allows you to expose data from Garmin Connect to Home Assistant";
     homepage = "https://github.com/cyberjunky/home-assistant-garmin_connect";
-    maintainers = with maintainers; [ matthiasbeyer ];
+    maintainers = with maintainers; [
+      matthiasbeyer
+      dmadisetti
+    ];
     license = licenses.mit;
   };
 }
