From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.localtuya: init at 2025.2.1
Date: Wed, 19 Feb 2025 00:30:45 +0000
Message-ID: <383209.patch.5ee30e862c07@nixpkgs.nixlore.dev>
In-Reply-To: <383209@nixpkgs.nixlore.dev>
References: <383209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383209/commits/5ee30e862c071f95e4a9067553ff3f5608dd4224
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/localtuya/package.nix    | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/localtuya/package.nix b/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
index 2b0e06cf1b4b..75be76ebd3c5 100644
--- a/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
@@ -5,21 +5,21 @@
 }:
 
 buildHomeAssistantComponent rec {
-  owner = "rospogrigio";
+  owner = "xZetsubou";
   domain = "localtuya";
-  version = "5.2.2";
+  version = "2025.2.1";
 
   src = fetchFromGitHub {
-    owner = "rospogrigio";
-    repo = "localtuya";
-    rev = "v${version}";
-    hash = "sha256-GexGUu4hevRDGF7gv7Jklr5YZJV+QH3kZN7p+eK9HlM=";
+    owner = "xZetsubou";
+    repo = "hass-localtuya";
+    rev = version;
+    hash = "sha256-on/KuZSJOCBGNRnGtxgGB5bquznjeJ+xMYNVnW67m0s=";
   };
 
   meta = with lib; {
-    changelog = "https://github.com/rospogrigio/localtuya/releases/tag/${version}";
-    description = "Home Assistant custom Integration for local handling of Tuya-based devices";
-    homepage = "https://github.com/rospogrigio/localtuya";
+    changelog = "https://github.com/xZetsubou/hass-localtuya/releases/tag/${version}";
+    description = "Home Assistant custom Integration for local handling of Tuya-based devices, fork from local-tuya";
+    homepage = "https://github.com/xZetsubou/hass-localtuya";
     maintainers = with maintainers; [ rhoriguchi ];
     license = licenses.gpl3Only;
   };
