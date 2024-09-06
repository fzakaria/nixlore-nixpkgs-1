From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solis-sensor: 3.6.0 -> 3.7.0
Date: Fri, 06 Sep 2024 12:41:29 +0000
Message-ID: <340078.patch.392636d8df7f@nixpkgs.nixlore.dev>
In-Reply-To: <340078@nixpkgs.nixlore.dev>
References: <340078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340078/commits/392636d8df7ffd4bb294f12e5f5dc753384a42df
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hultenvp/solis-sensor/releases/tag/v3.7.0
---
 .../custom-components/solis-sensor/default.nix               | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix b/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix
index 544223b43080..2a370fc9de11 100644
--- a/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix
@@ -8,19 +8,20 @@
 buildHomeAssistantComponent rec {
   owner = "hultenvp";
   domain = "solis";
-  version = "3.6.0";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "hultenvp";
     repo = "solis-sensor";
     rev = "v${version}";
-    sha256 = "sha256-DIUhUN1UfyXptaldJBsQEsImEnQqi4zFFKp70yXxDSk=";
+    sha256 = "sha256-bKe8c+gQj9jvZKlqcbLiD6NhPDJVy/2mxRM8jjlOPnI=";
   };
 
   dependencies = [ aiofiles ];
 
   meta = with lib; {
     description = "Home Assistant integration for the SolisCloud PV Monitoring portal via SolisCloud API";
+    changelog = "https://github.com/hultenvp/solis-sensor/releases/tag/v${version}";
     homepage = "https://github.com/hultenvp/solis-sensor";
     license = licenses.asl20;
     maintainers = with maintainers; [ jnsgruk ];
