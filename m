From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.dwd: add emilylange as maintainer
Date: Mon, 16 Sep 2024 18:52:06 +0000
Message-ID: <342371.patch.c3d7d6eeba39@nixpkgs.nixlore.dev>
In-Reply-To: <342371@nixpkgs.nixlore.dev>
References: <342371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342371/commits/c3d7d6eeba39ed30e0816c1b78744d1fd4d85bf5
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/home-assistant/custom-components/dwd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dwd/default.nix b/pkgs/servers/home-assistant/custom-components/dwd/default.nix
index cc66e00423c5..5d8cba11f2d7 100644
--- a/pkgs/servers/home-assistant/custom-components/dwd/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/dwd/default.nix
@@ -26,6 +26,9 @@ buildHomeAssistantComponent rec {
     description = "Custom component for Home Assistant that integrates weather data (measurements and forecasts) of Deutscher Wetterdienst";
     homepage = "https://github.com/hg1337/homeassistant-dwd";
     license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
+    maintainers = with maintainers; [
+      hexa
+      emilylange
+    ];
   };
 }
