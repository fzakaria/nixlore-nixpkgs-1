From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytaglib: 3.0.0 -> 3.0.1
Date: Mon, 24 Mar 2025 14:34:43 +0000
Message-ID: <392725.patch.96d9fd0a44ba@nixpkgs.nixlore.dev>
In-Reply-To: <392725@nixpkgs.nixlore.dev>
References: <392725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392725/commits/96d9fd0a44baeeeafc84a0b54a6e0c7082bd6d45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytaglib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytaglib/default.nix b/pkgs/development/python-modules/pytaglib/default.nix
index a05c94958e6b..ce8e5c499c16 100644
--- a/pkgs/development/python-modules/pytaglib/default.nix
+++ b/pkgs/development/python-modules/pytaglib/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pytaglib";
-  version = "3.0.0";
+  version = "3.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "supermihi";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-TP3XScPDXlEnSR/BKcbF+DLt3rv8eyHrGwaBPAjIfA8=";
+    hash = "sha256-K9K30NFBcmxlYDQQ4YUhGzaPNVmLt0/L0JDrCtyKwLA=";
   };
 
   buildInputs = [
