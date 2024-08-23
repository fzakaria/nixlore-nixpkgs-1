From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.mass: 2024.6.2 -> 2024.8.1
Date: Fri, 23 Aug 2024 02:34:11 +0000
Message-ID: <336666.patch.5ab545c33a67@nixpkgs.nixlore.dev>
In-Reply-To: <336666@nixpkgs.nixlore.dev>
References: <336666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336666/commits/5ab545c33a671f7988e9c0539c000e98d386c773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/music-assistant/hass-music-assistant/compare/2024.6.2...2024.8.1
---
 .../servers/home-assistant/custom-components/mass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass/default.nix b/pkgs/servers/home-assistant/custom-components/mass/default.nix
index 08382d024f8e..6b00ced098b4 100644
--- a/pkgs/servers/home-assistant/custom-components/mass/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass/default.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "music-assistant";
   domain = "mass";
-  version = "2024.6.2";
+  version = "2024.8.1";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "hass-music-assistant";
     rev = version;
-    hash = "sha256-Wvc+vUYkUJmS4U34Sh/sDCVXmQA0AtEqIT8MNXd++3M=";
+    hash = "sha256-lrJx2wsVY0aJ+iVBxbZryC6QRvaXdxjBsTma/4ptl4o=";
   };
 
   postPatch = ''
