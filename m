From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.yoto_ha: 1.22.4 -> 1.22.6
Date: Mon, 27 Jan 2025 20:37:06 +0000
Message-ID: <377398.patch.e8d081f8c50c@nixpkgs.nixlore.dev>
In-Reply-To: <377398@nixpkgs.nixlore.dev>
References: <377398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377398/commits/e8d081f8c50c48e09455adfc3d1ba6331010e387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cdnninja/yoto_ha/compare/refs/tags/v1.22.4...v1.22.6

Changelog: https://github.com/cdnninja/yoto_ha/releases/tag/v1.22.5
           https://github.com/cdnninja/yoto_ha/releases/tag/v1.22.6
---
 .../home-assistant/custom-components/yoto_ha/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix b/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
index 7fc52d8ff0dd..7e9c77164c70 100644
--- a/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "cdnninja";
   domain = "yoto";
-  version = "1.22.4";
+  version = "1.22.6";
 
   src = fetchFromGitHub {
     owner = "cdnninja";
     repo = "yoto_ha";
     tag = "v${version}";
-    hash = "sha256-4OKiXwluatm/WRO77tK/VE+fnRn7Cvvh4et3SjANJWE=";
+    hash = "sha256-6igIcDGPYUOz5dWZr9TKFmoYoUCsZOpfpESTxYRR67w=";
   };
 
   dependencies = [
