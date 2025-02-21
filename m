From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.volkswagen_we_connect_id: 0.2.3 -> 0.2.6
Date: Fri, 21 Feb 2025 05:33:03 +0000
Message-ID: <383845.patch.dc0ad0397752@nixpkgs.nixlore.dev>
In-Reply-To: <383845@nixpkgs.nixlore.dev>
References: <383845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383845/commits/dc0ad039775205d572cc28adb084d4d1586cc9b9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mitch-dc/volkswagen_we_connect_id/compare/refs/tags/v0.2.3...v0.2.6

Changelog: https://github.com/mitch-dc/volkswagen_we_connect_id/releases/tag/v0.2.4
           https://github.com/mitch-dc/volkswagen_we_connect_id/releases/tag/v0.2.5
           https://github.com/mitch-dc/volkswagen_we_connect_id/releases/tag/v0.2.6
---
 .../custom-components/volkswagen_we_connect_id/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix b/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix
index a1799d864e24..2077213c1ed3 100644
--- a/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "mitch-dc";
   domain = "volkswagen_we-connect_id";
-  version = "0.2.3";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "volkswagen_we_connect_id";
     tag = "v${version}";
-    hash = "sha256-hok1ICAHMfvfMucBYkgWD68Tsn9E33Z/ouoRwFqHHF4=";
+    hash = "sha256-f5guxLE93QtTPV1zw1313bzF521pVr0vsUa3hzcRmJo=";
   };
 
   dependencies = [
