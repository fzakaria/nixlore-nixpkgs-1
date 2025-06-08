From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.ntfy: 1.2.0-pre.2 -> 1.2.0
Date: Sun, 08 Jun 2025 16:29:24 +0000
Message-ID: <415061.patch.3268a1fb2002@nixpkgs.nixlore.dev>
In-Reply-To: <415061@nixpkgs.nixlore.dev>
References: <415061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415061/commits/3268a1fb20028a558f81642e14b94f1aed113a06
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hbrennhaeuser/homeassistant_integration_ntfy/releases/tag/v1.2.0
(cherry picked from commit 35a22ca9e844036323675f2fb4df08d81df3a409)
---
 .../servers/home-assistant/custom-components/ntfy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
index 20468ad516e8..cbe51a92e7d4 100644
--- a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hbrennhaeuser";
   domain = "ntfy";
-  version = "1.2.0-pre.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant_integration_ntfy";
     rev = "v${version}";
-    hash = "sha256-ydWZ4ApYQ9kyMA5A2OGXG323/7H3fa2XPiOAFBZNM30=";
+    hash = "sha256-cy4aHrUdFlMGQt9we0pA8TEGffQEGptZoaSKxwXD4kM=";
   };
 
   dependencies = [
