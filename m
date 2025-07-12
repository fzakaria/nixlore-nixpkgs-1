From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] intel-graphics-compiler: 2.14.1 -> 2.16.0
Date: Sat, 12 Jul 2025 00:07:47 +0000
Message-ID: <424468.patch.a0ae8df9f299@nixpkgs.nixlore.dev>
In-Reply-To: <424468@nixpkgs.nixlore.dev>
References: <424468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424468/commits/a0ae8df9f299ce61b4878ed820863b213aff745d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/intel/intel-graphics-compiler/compare/v2.14.1...v2.16.0

Changelog: https://github.com/intel/intel-graphics-compiler/releases/tag/refs/tags/v2.16.0
---
 pkgs/by-name/in/intel-graphics-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index 7f43e9edbb90..00ff791d94ec 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "2.14.1";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-graphics-compiler";
     tag = "v${version}";
-    hash = "sha256-PBUKLvP9h7AhYbaxjAC749sQqYJLAjNpWfME8t84D0k=";
+    hash = "sha256-vtVktc77OT7OANVXnLvEQx+NEQBPrTE5FFynXhpsK7o=";
   };
 
   postPatch = ''
