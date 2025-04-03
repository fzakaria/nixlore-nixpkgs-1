From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] home-assistant.python.pkgs.home-assistant-frontend: 20250306.0 -> 20250401.0
Date: Thu, 03 Apr 2025 21:35:09 +0000
Message-ID: <395862.patch.ffb41d4dae8d@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/ffb41d4dae8dfebc601a3b9bb2a0940eb8351a90
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/home-assistant/frontend/releases/tag/20250312.0
           https://github.com/home-assistant/frontend/releases/tag/20250326.0
           https://github.com/home-assistant/frontend/releases/tag/20250327.0
           https://github.com/home-assistant/frontend/releases/tag/20250327.1
           https://github.com/home-assistant/frontend/releases/tag/20250328.0
           https://github.com/home-assistant/frontend/releases/tag/20250331.0
           https://github.com/home-assistant/frontend/releases/tag/20250401.0
---
 pkgs/servers/home-assistant/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index 54b4b316e9ff..a40480769441 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -8,7 +8,7 @@ buildPythonPackage rec {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20250306.0";
+  version = "20250401.0";
   format = "wheel";
 
   src = fetchPypi {
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-Nsh5zCyD72bjQ89BW5lmHdyWW9rxo+v2AW5fSOux/OA=";
+    hash = "sha256-EgNXMXVjGnNB4Q1U1HDXMNhJcMaVC9W1w2g4W83INOY=";
   };
 
   # there is nothing to strip in this package
