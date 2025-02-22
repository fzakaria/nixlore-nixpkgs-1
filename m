From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] home-assistant-custom-components.nest_protect: 0.3.12 -> 0.4.0
Date: Sat, 22 Feb 2025 04:09:48 +0000
Message-ID: <384144.patch.cd5cd3623ab8@nixpkgs.nixlore.dev>
In-Reply-To: <384144@nixpkgs.nixlore.dev>
References: <384144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384144/commits/cd5cd3623ab8d0bdfbdb2f40c13f2c9f9ab0a5bd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iMicknl/ha-nest-protect/releases/tag/v0.4.0
---
 .../home-assistant/custom-components/nest_protect/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
index 838fd05a1e36..6bfe72a4d91d 100644
--- a/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
@@ -6,13 +6,13 @@
 buildHomeAssistantComponent rec {
   owner = "iMicknl";
   domain = "nest_protect";
-  version = "0.3.12";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-nest-protect";
     tag = "v${version}";
-    hash = "sha256-IiHndx+mQVfpMLisiRwSEhrFJ3mJ4qaWTxZrubowkQs=";
+    hash = "sha256-UAVyfI+cHYx0va2P14moyy6BbhNegsdLWtiex5QeFrs=";
   };
 
   dontBuild = true;
