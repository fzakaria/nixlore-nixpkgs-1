From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: 3.13.5 -> 3.13.6
Date: Sat, 04 Jan 2025 19:28:43 +0000
Message-ID: <370951.patch.21a5a0a03072@nixpkgs.nixlore.dev>
In-Reply-To: <370951@nixpkgs.nixlore.dev>
References: <370951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370951/commits/21a5a0a030720777bbf2ba6af98bd79f7b96b154
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Flexget/Flexget/releases/tag/v3.13.6
---
 pkgs/by-name/fl/flexget/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index 7ca46e9e1cdb..6d88b0a87725 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "flexget";
-  version = "3.13.5";
+  version = "3.13.6";
   pyproject = true;
 
   # Fetch from GitHub in order to use `requirements.in`
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
     owner = "Flexget";
     repo = "Flexget";
     tag = "v${version}";
-    hash = "sha256-R6E5NWnrnezJsDm+Nnqgibv4e6mXVrOrKaCl/MBqUnY=";
+    hash = "sha256-I6AQtoGk/YUDM5DzegvLi8QmVvoma16zJGZ8BMUUN3c=";
   };
 
   # relax dep constrains, keep environment constraints
