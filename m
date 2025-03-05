From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.waste_collection_schedule: 2.6.0 -> 2.7.0
Date: Wed, 05 Mar 2025 16:48:35 +0000
Message-ID: <387330.patch.25d2e2d67fbd@nixpkgs.nixlore.dev>
In-Reply-To: <387330@nixpkgs.nixlore.dev>
References: <387330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387330/commits/25d2e2d67fbddb877d7218395bd401d2bf7279ab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mampfes/hacs_waste_collection_schedule/compare/refs/tags/2.6.0...2.7.0

Changelog: https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/2.7.0
---
 .../custom-components/waste_collection_schedule/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index e67f4f32dff7..43f69ac891f2 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -7,18 +7,19 @@
   icalevents,
   lxml,
   pycryptodome,
+  pypdf,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hacs_waste_collection_schedule";
     tag = version;
-    hash = "sha256-gfL5Nxe8io7DTya5x8aQ5PhxiH8rb8L3/CA+UqKEDAk=";
+    hash = "sha256-llrECprqzjioEAF+eGbDJ8pkyG3ejTrQd5L60JpPp/Y=";
   };
 
   dependencies = [
@@ -27,6 +28,7 @@ buildHomeAssistantComponent rec {
     icalevents
     lxml
     pycryptodome
+    pypdf
   ];
 
   meta = with lib; {
