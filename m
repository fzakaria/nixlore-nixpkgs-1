From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.rl_json: 0.15.2 -> 0.15.3
Date: Thu, 26 Jun 2025 17:33:05 +0000
Message-ID: <420288.patch.ea70cbe11d96@nixpkgs.nixlore.dev>
In-Reply-To: <420288@nixpkgs.nixlore.dev>
References: <420288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420288/commits/ea70cbe11d9621d1d5cd6b939102b5b6a4e1896f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RubyLane/rl_json/compare/0.15.2...0.15.3
---
 pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
index 7a10f70c8d5d..fd67dfc347f9 100644
--- a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
+++ b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rl_json";
-  version = "0.15.2";
+  version = "0.15.3";
 
   src = fetchFromGitHub {
     owner = "RubyLane";
     repo = "rl_json";
     rev = finalAttrs.version;
-    hash = "sha256-y62N4DK80baJx7tQ562ZWOEpKcDldKS1pEwR7NpzuZQ=";
+    hash = "sha256-JyJBf8lMrO/P5grOMojqs1PRoMPRsPWGQYS33eB7bRI=";
     fetchSubmodules = true;
   };
 
