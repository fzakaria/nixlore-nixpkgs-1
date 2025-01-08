From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.waste_collection_schedule: 2.5.0 -> 2.6.0
Date: Wed, 08 Jan 2025 17:54:44 +0000
Message-ID: <372192.patch.ae2430837d6b@nixpkgs.nixlore.dev>
In-Reply-To: <372192@nixpkgs.nixlore.dev>
References: <372192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372192/commits/ae2430837d6b2f7137cb99a6e9cea87b76a5daef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mampfes/hacs_waste_collection_schedule/compare/refs/tags/2.5.0...2.6.0

Changelog: https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/2.6.0
---
 .../custom-components/waste_collection_schedule/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index 7345dcd2fc61..e67f4f32dff7 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -7,19 +7,18 @@
   icalevents,
   lxml,
   pycryptodome,
-  recurring-ical-events,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hacs_waste_collection_schedule";
     tag = version;
-    hash = "sha256-8AUaVcVCZ+WCLrmEQhIEohEWmeG6g7t3EjVdF9FUyJQ=";
+    hash = "sha256-gfL5Nxe8io7DTya5x8aQ5PhxiH8rb8L3/CA+UqKEDAk=";
   };
 
   dependencies = [
@@ -28,7 +27,6 @@ buildHomeAssistantComponent rec {
     icalevents
     lxml
     pycryptodome
-    recurring-ical-events
   ];
 
   meta = with lib; {
