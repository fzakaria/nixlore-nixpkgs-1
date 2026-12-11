From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.11.25.20261127 -> 2026.12.8.20261209
Date: Fri, 11 Dec 2026 21:00:45 +0000
Message-ID: <601024.patch.cfe2ff232569@nixpkgs.nixlore.dev>
In-Reply-To: <601024@nixpkgs.nixlore.dev>
References: <601024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601024/commits/cfe2ff232569ac7e0dde37d0a631ff286998bc9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index 7ca241c804a1..18c87710922a 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.11.25.20261127";
+  version = "2026.12.8.20261209";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-069kqqsJ4NuWUcjloGaT7is57jySuhiPC/Hqn60ftjY=";
+    hash = "sha256-vgrnUH3XVrLtXpmIQkPg5qcuWk+Zgrd7SZTcAqMdzlQ=";
   };
 
   build-system = [ setuptools ];
