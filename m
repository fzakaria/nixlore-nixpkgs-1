From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-viewer: 3.13 -> 3.15
Date: Sat, 21 Jun 2025 15:22:01 +0000
Message-ID: <418784.patch.367964b70d88@nixpkgs.nixlore.dev>
In-Reply-To: <418784@nixpkgs.nixlore.dev>
References: <418784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418784/commits/367964b70d886268c94609e480894a7ad00c1bef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arunsivaramanneo/gpu-viewer/compare/refs/tags/v3.13...refs/tags/v3.15

Changelog: https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v3.15
---
 pkgs/by-name/gp/gpu-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index f726b77f1c9f..928660bdbe43 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -29,14 +29,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gpu-viewer";
-  version = "3.13";
+  version = "3.15";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "arunsivaramanneo";
     repo = "gpu-viewer";
     tag = "v${version}";
-    hash = "sha256-0owVFnAy2jncNzcWma8vLAAXWOZJ7d56yfn5fr2c2lU=";
+    hash = "sha256-fZsieETJqLbqq3UWtxRtOk5DpxHaTZfYeOLsBTlUtuo=";
   };
 
   nativeBuildInputs = [
