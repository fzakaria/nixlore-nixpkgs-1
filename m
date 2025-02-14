From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yewtube: 2.12.0 -> 2.12.1
Date: Fri, 14 Feb 2025 22:00:50 +0000
Message-ID: <382148.patch.355f19f43637@nixpkgs.nixlore.dev>
In-Reply-To: <382148@nixpkgs.nixlore.dev>
References: <382148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382148/commits/355f19f43637398d483883c49808c0d5dbb1d328
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mps-youtube/yewtube/compare/refs/tags/v2.12.0...v2.12.1
(cherry picked from commit 80ae1ba91339bbc4b260ddb8f0f57b1efd3e72f9)
---
 pkgs/by-name/ye/yewtube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yewtube/package.nix b/pkgs/by-name/ye/yewtube/package.nix
index 0509cdaec948..18b3746925ce 100644
--- a/pkgs/by-name/ye/yewtube/package.nix
+++ b/pkgs/by-name/ye/yewtube/package.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "yewtube";
-  version = "2.12.0";
+  version = "2.12.1";
 
   src = fetchFromGitHub {
     owner = "mps-youtube";
     repo = "yewtube";
     tag = "v${version}";
-    hash = "sha256-66cGnEEISC+lZAYhFXuVdDtwh1TgwvCP6nBD84z2z0I=";
+    hash = "sha256-+V9t71Z8PKioM7HWlzTB6X7EokAWgqC3fQJr5tkPdq8=";
   };
 
   postPatch = ''
