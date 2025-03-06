From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gymnasium: 1.1.0 -> 1.1.1
Date: Thu, 06 Mar 2025 16:19:29 +0000
Message-ID: <387631.patch.6e22fe5fbecc@nixpkgs.nixlore.dev>
In-Reply-To: <387631@nixpkgs.nixlore.dev>
References: <387631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387631/commits/6e22fe5fbeccb6567b504b1c4732ba4e68a0dc59
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/gymnasium/compare/refs/tags/v1.1.0...v1.1.1

Changelog: https://github.com/Farama-Foundation/Gymnasium/releases/tag/v1.1.1
---
 pkgs/development/python-modules/gymnasium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index c70a4081cebb..a87833f8bb63 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "gymnasium";
-  version = "1.1.0";
+  version = "1.1.1";
 
   pyproject = true;
 
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "Farama-Foundation";
     repo = "gymnasium";
     tag = "v${version}";
-    hash = "sha256-o+rxEMxiw4BP1lTk0xTXjqXS2C9vuHBzE8F7ZEVHmIc=";
+    hash = "sha256-5uE6ANOxVCeV5GMDGG+0j5JY2t++jw+mZFFHGl+sTfw=";
   };
 
   build-system = [ setuptools ];
