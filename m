From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "home-assistant-custom-components.homematicip_local: 1.73.0 -> 1.74.0"
Date: Sun, 15 Dec 2024 17:54:19 +0000
Message-ID: <365404.patch.391a61633b24@nixpkgs.nixlore.dev>
In-Reply-To: <365404@nixpkgs.nixlore.dev>
References: <365404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365404/commits/391a61633b2444359ed0b688887e7a468ac65537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c7ea95dbe45dd7c5da31e089b538258ee74e37e0.
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 857867e349ad..b460d1748824 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "danielperna84";
   domain = "homematicip_local";
-  version = "1.74.0";
+  version = "1.73.0";
 
   src = fetchFromGitHub {
     owner = "danielperna84";
     repo = "custom_homematic";
     rev = "refs/tags/${version}";
-    hash = "sha256-UdM/T68VK3Dh585rm3qnZ9LtRgpumfzk4TaGGIfYdoM=";
+    hash = "sha256-1ssmaX6G03i9KYgjCRMZqOG2apEZ0069fQnmVy2BVhA=";
   };
 
   dependencies = [
