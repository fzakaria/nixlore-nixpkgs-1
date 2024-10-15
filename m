From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.yassi: 0.4.0 -> 0.4.1
Date: Tue, 15 Oct 2024 06:57:08 +0000
Message-ID: <348705.patch.447d4686a327@nixpkgs.nixlore.dev>
In-Reply-To: <348705@nixpkgs.nixlore.dev>
References: <348705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348705/commits/447d4686a327ea3aadff3c00b944104786b29edf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/samuelspagl/ha_samsung_soundbar/compare/0.4.0...0.4.1

Changelog: https://github.com/samuelspagl/ha_samsung_soundbar/releases/tag/0.4.1
---
 .../home-assistant/custom-components/yassi/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yassi/default.nix b/pkgs/servers/home-assistant/custom-components/yassi/default.nix
index 39d8cd5145b5..3e69dc6ae8bb 100644
--- a/pkgs/servers/home-assistant/custom-components/yassi/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/yassi/default.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "samuelspagl";
   domain = "samsung_soundbar";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha_samsung_soundbar";
     rev = version;
-    hash = "sha256-pkwkXI05zDMEXPoE90YJBxoPYlzmSHH/BLExq0J1JrQ=";
+    hash = "sha256-uhyUQebAx4g1PT/urbyx8EZNFE9vIY0bUAKmgCwY3aQ=";
   };
 
   propagatedBuildInputs = [ pysmartthings ];
