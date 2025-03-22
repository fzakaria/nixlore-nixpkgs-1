From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-viewer: 3.10 -> 3.12
Date: Sat, 22 Mar 2025 22:19:07 +0000
Message-ID: <392213.patch.b8696461c8e2@nixpkgs.nixlore.dev>
In-Reply-To: <392213@nixpkgs.nixlore.dev>
References: <392213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392213/commits/b8696461c8e2c820bcdb5ad69f902fdc89c90955
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arunsivaramanneo/gpu-viewer/compare/refs/tags/v3.10...v3.12

Changelog: https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v3.12
---
 pkgs/by-name/gp/gpu-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index 9e258b2e5de9..ebc91e8e9d7f 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -29,14 +29,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gpu-viewer";
-  version = "3.10";
+  version = "3.12";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "arunsivaramanneo";
     repo = "gpu-viewer";
     tag = "v${version}";
-    hash = "sha256-0rbg3T9OXnSZ5+2cjgfNitAv1LgdO0N90wWJifzHcsg=";
+    hash = "sha256-wVgAAKqlf5mtj2u+DsRPvYeVta7wAr+eCXVM1c/l6bo=";
   };
 
   nativeBuildInputs = [
