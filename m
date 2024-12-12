From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] home-assistant-custom-components.elevenlabs_tts: 2.3.0 -> 2.4.0
Date: Thu, 12 Dec 2024 02:16:10 +0000
Message-ID: <364426.patch.b2f1554aa501@nixpkgs.nixlore.dev>
In-Reply-To: <364426@nixpkgs.nixlore.dev>
References: <364426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364426/commits/b2f1554aa501d660b3b522725ec3cadfccdcc257
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/carleeno/elevenlabs_tts/releases/tag/2.4.0
---
 .../custom-components/elevenlabs_tts/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix b/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
index f69117f21547..11b95d1d284c 100644
--- a/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "carleeno";
   domain = "elevenlabs_tts";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "carleeno";
     repo = "elevenlabs_tts";
     rev = "refs/tags/${version}";
-    hash = "sha256-7/Di3K7b0IzxatqBXqgVeMziRwalOVmIJ5IuEWJVjkE=";
+    hash = "sha256-/hszK5J1iGB46WfmCCK9/F0JOR405gplMwVC4niAqig=";
   };
 
   meta = with lib; {
