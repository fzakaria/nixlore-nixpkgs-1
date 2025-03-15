From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioharmony: 0.4.1 -> 0.5.2
Date: Sat, 15 Mar 2025 08:13:54 +0000
Message-ID: <390057.patch.1711da9b2f40@nixpkgs.nixlore.dev>
In-Reply-To: <390057@nixpkgs.nixlore.dev>
References: <390057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390057/commits/1711da9b2f40a2dfae5a5d48ac934ee90917d2e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Harmony-Libs/aioharmony/compare/refs/tags/v0.4.1...v0.5.2
---
 pkgs/development/python-modules/aioharmony/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioharmony/default.nix b/pkgs/development/python-modules/aioharmony/default.nix
index a156ac6fd94c..2c2f991b6a9d 100644
--- a/pkgs/development/python-modules/aioharmony/default.nix
+++ b/pkgs/development/python-modules/aioharmony/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "aioharmony";
-  version = "0.4.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Harmony-Libs";
     repo = "aioharmony";
     tag = "v${version}";
-    hash = "sha256-X7oL4jokomNLhBEp4z8t11Yv/4pNDnqFurPmChXUU3o=";
+    hash = "sha256-QFl+OqduNGxs/+QNXpNZqtys0OTCWGmKTNa1Xht4Fuw=";
   };
 
   build-system = [ setuptools ];
