From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.moonraker: 1.14.0 -> 1.15.0
Date: Fri, 11 Dec 2026 16:16:47 +0000
Message-ID: <600891.patch.d433bfb2a88b@nixpkgs.nixlore.dev>
In-Reply-To: <600891@nixpkgs.nixlore.dev>
References: <600891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600891/commits/d433bfb2a88b91a08666c10e9d4c0dfdf06c139d
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/1.15.0
---
 .../home-assistant/custom-components/moonraker/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index 4e46f9c18f32..7eba46c5a09c 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -15,13 +15,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "marcolivierarsenault";
   domain = "moonraker";
-  version = "1.14.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "marcolivierarsenault";
     repo = "moonraker-home-assistant";
     tag = finalAttrs.version;
-    hash = "sha256-6UvTQx5pjq/99I0ptw4chQlMqQZwo0xpD2Mc0L077eI=";
+    hash = "sha256-W1OrU0B2RCz+3dGWuXRpK3EaTmwq3cnFoUSNOO7YgQo=";
   };
 
   dependencies = [
