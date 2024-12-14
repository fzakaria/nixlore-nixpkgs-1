From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-synapse: 1.121.0 -> 1.121.1
Date: Sat, 14 Dec 2024 12:37:44 +0000
Message-ID: <365176.patch.cccc83bc9c61@nixpkgs.nixlore.dev>
In-Reply-To: <365176@nixpkgs.nixlore.dev>
References: <365176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365176/commits/cccc83bc9c61e70ecedc69b654f0adbd10551c18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/element-hq/synapse/compare/v1.121.0...v1.121.1

Changelog: https://github.com/element-hq/synapse/releases/tag/v1.121.1
(cherry picked from commit 36d4f4be04ddc390994f008bcf0fdddffa56429c)
---
 pkgs/servers/matrix-synapse/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 050ccc1f308c..a1f78d9a2158 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -18,20 +18,20 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.121.0";
+  version = "1.121.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "synapse";
     rev = "v${version}";
-    hash = "sha256-lFtu/vANZj88A6Ak8TopowmNONvtKmUI2bQHwmrA6u0=";
+    hash = "sha256-0sLzngo6jBpKyqgw8XwgPzpmSWR7pjXT58XcDJCUq0s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-/sWUIxwY+ofQwW2CQsOEMcwpUqxoiBhuSpgVleXF8+A=";
+    hash = "sha256-LGFuz3NtNqH+XumJOirvflH0fyfTtqz5qgYlJx2fmAU=";
   };
 
   postPatch = ''
