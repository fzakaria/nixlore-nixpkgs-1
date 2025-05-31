From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timetagger_cli: 24.7.1 -> 25.5.1
Date: Sat, 31 May 2025 00:27:05 +0000
Message-ID: <412525.patch.cba3d19e354c@nixpkgs.nixlore.dev>
In-Reply-To: <412525@nixpkgs.nixlore.dev>
References: <412525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412525/commits/cba3d19e354c42bbfa960c8f30cd3a0204d6da61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timetagger_cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timetagger_cli/package.nix b/pkgs/by-name/ti/timetagger_cli/package.nix
index a00326bacda2..55cd89448477 100644
--- a/pkgs/by-name/ti/timetagger_cli/package.nix
+++ b/pkgs/by-name/ti/timetagger_cli/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "timetagger_cli";
-  version = "24.7.1";
+  version = "25.5.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = "timetagger_cli";
     tag = "v${version}";
-    hash = "sha256-PEuSFDkBqDegZD0Nh8jRJ/zm/6vT2lq7/llbXBvojkc=";
+    hash = "sha256-UklsHcVyCpWDHOxu+oB8RvwY+laEBFnDyjejS/GzgHE=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
