From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gmt: 6.4.0 -> 6.5.0
Date: Mon, 09 Sep 2024 07:46:51 +0000
Message-ID: <340707.patch.6889e8eeeec3@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707/commits/6889e8eeeec391ad7c0c2d08a04a474d62ba050f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GenericMappingTools/gmt/compare/refs/tags/6.4.0...6.5.0
---
 pkgs/applications/gis/gmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
index b33efefaefc1..2aff73095635 100644
--- a/pkgs/applications/gis/gmt/default.nix
+++ b/pkgs/applications/gis/gmt/default.nix
@@ -36,12 +36,12 @@ let
   };
 in stdenv.mkDerivation (finalAttrs: {
   pname = "gmt";
-  version = "6.4.0";
+  version = "6.5.0";
   src = fetchFromGitHub {
     owner = "GenericMappingTools";
     repo = "gmt";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-rRNEo7dGkmgrkhNCBacyfBYrl7zHnE0KMWQHT0Ekbo0=";
+    hash = "sha256-KKIYhljCtk9t9CuvTLsSGvUkUwazWTm9ymBB3wLwSoI=";
   };
 
   nativeBuildInputs = [
