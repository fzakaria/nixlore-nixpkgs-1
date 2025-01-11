From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] home-assistant-custom-components.midea-air-appliances-lan: 0.9.4 -> 0.9.6
Date: Sat, 11 Jan 2025 14:48:15 +0000
Message-ID: <372947.patch.06ea272b857d@nixpkgs.nixlore.dev>
In-Reply-To: <372947@nixpkgs.nixlore.dev>
References: <372947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372947/commits/06ea272b857d29d779564c3b32b9d3a592ca59b1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/compare/v0.9.4...v0.9.6

Changelog: https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/releases/tag/v0.9.6
---
 .../custom-components/midea-air-appliances-lan/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
index 9195553ba62b..8e4b7ca0059c 100644
--- a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "nbogojevic";
   domain = "midea_dehumidifier_lan";
-  version = "0.9.4";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-midea-air-appliances-lan";
     rev = "v${version}";
-    hash = "sha256-Fl8qwsW9NdjnYdu7IGQDelXTLqNx5ioUoxkhv+p5L0I=";
+    hash = "sha256-61LAecJRHQi9/Wf4L25HwAMOV5Yzsr8irAnh5xuWJ7c=";
   };
 
   dependencies = [ midea-beautiful-air ];
