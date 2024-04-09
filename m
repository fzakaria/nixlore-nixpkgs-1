From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.yassi: update license
Date: Tue, 09 Apr 2024 05:22:41 +0000
Message-ID: <302753.patch.a5c20e136cf1@nixpkgs.nixlore.dev>
In-Reply-To: <302753@nixpkgs.nixlore.dev>
References: <302753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302753/commits/a5c20e136cf144a16f4ad655397619bdb08ac2aa
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/home-assistant/custom-components/yassi/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yassi/default.nix b/pkgs/servers/home-assistant/custom-components/yassi/default.nix
index 1d414487e338..266d926b086b 100644
--- a/pkgs/servers/home-assistant/custom-components/yassi/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/yassi/default.nix
@@ -23,7 +23,6 @@ buildHomeAssistantComponent rec {
     homepage = "https://ha-samsung-soundbar.vercel.app/";
     changelog = "https://github.com/samuelspagl/ha_samsung_soundbar/releases/tag/${version}";
     maintainers = with maintainers; [ k900 ];
-    # https://github.com/samuelspagl/ha_samsung_soundbar/issues/31
-    license = licenses.unfree;
+    license = licenses.mit;
   };
 }
