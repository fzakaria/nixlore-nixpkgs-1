From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-synapse: 1.120.2 -> 1.121.0
Date: Sat, 14 Dec 2024 12:37:43 +0000
Message-ID: <365176.patch.6bf96cbe6651@nixpkgs.nixlore.dev>
In-Reply-To: <365176@nixpkgs.nixlore.dev>
References: <365176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365176/commits/6bf96cbe6651a43ede310d432e95ea6ddcd3c73f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/element-hq/synapse/compare/v1.120.2...v1.121.0

Changelog: https://github.com/element-hq/synapse/releases/tag/v1.121.0
(cherry picked from commit 09cbe2120f6dce6fdc0430f322113fa3cadfce1a)
---
 pkgs/servers/matrix-synapse/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 39a9f59ce263..050ccc1f308c 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -18,20 +18,20 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.120.2";
+  version = "1.121.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "synapse";
     rev = "v${version}";
-    hash = "sha256-GW5ZcrVLLR2dPADHasdqhtV8HF+X+N4W3/OZCFBd2uI=";
+    hash = "sha256-lFtu/vANZj88A6Ak8TopowmNONvtKmUI2bQHwmrA6u0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-5x64eKFuiTWuzwbuhfJ38rksYowq9Nq3LTYCMwuXKzc=";
+    hash = "sha256-/sWUIxwY+ofQwW2CQsOEMcwpUqxoiBhuSpgVleXF8+A=";
   };
 
   postPatch = ''
