From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.gymnasium: 1.0.0 -> 1.1.0
Date: Wed, 26 Feb 2025 12:29:42 +0000
Message-ID: <385238.patch.e3ba0c0e4336@nixpkgs.nixlore.dev>
In-Reply-To: <385238@nixpkgs.nixlore.dev>
References: <385238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385238/commits/e3ba0c0e4336c89ef872e27f1ad43d892bde68bc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/gymnasium/compare/refs/tags/v1.0.0...v1.1.0

Changelog: https://github.com/Farama-Foundation/Gymnasium/releases/tag/v1.1.0
---
 pkgs/development/python-modules/gymnasium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index 28037b9a6e66..c70a4081cebb 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "gymnasium";
-  version = "1.0.0";
+  version = "1.1.0";
 
   pyproject = true;
 
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "Farama-Foundation";
     repo = "gymnasium";
     tag = "v${version}";
-    hash = "sha256-Qchuz08yJ0giVrtKLC9vBgr28JrHQyAOCuoS239ivVw=";
+    hash = "sha256-o+rxEMxiw4BP1lTk0xTXjqXS2C9vuHBzE8F7ZEVHmIc=";
   };
 
   build-system = [ setuptools ];
