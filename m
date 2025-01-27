From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kestra: 0.20.0 -> 0.21.0
Date: Mon, 27 Jan 2025 09:49:55 +0000
Message-ID: <377263.patch.c8a67eccf353@nixpkgs.nixlore.dev>
In-Reply-To: <377263@nixpkgs.nixlore.dev>
References: <377263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377263/commits/c8a67eccf353c426044a3f0207f6c152f17a46fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kestra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index 474b7fa0024f..31653a931a3c 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "kestra";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kestra-io";
     repo = "libs";
-    rev = "v${version}";
-    hash = "sha256-Ck0eM3YZRRoORN77e46J9CG5Uj6Y7fNdVWAErT7LbpA=";
+    tag = "v${version}";
+    hash = "sha256-WaAw/PKoHPjbNrpCV6CuqUIb2Ysv4rHYFJbgGyU6li0=";
   };
 
   sourceRoot = "${src.name}/python";
