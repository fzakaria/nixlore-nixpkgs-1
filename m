From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyunifiprotect: 5.1.2 -> 6.0.1
Date: Mon, 08 Apr 2024 21:26:12 +0000
Message-ID: <302677.patch.8f6b4a048d47@nixpkgs.nixlore.dev>
In-Reply-To: <302677@nixpkgs.nixlore.dev>
References: <302677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302677/commits/8f6b4a048d47ef7ae01948599b7e5e24c3e5d3f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyunifiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyunifiprotect/default.nix b/pkgs/development/python-modules/pyunifiprotect/default.nix
index 7b7a042ad8be..7f70cc4e4916 100644
--- a/pkgs/development/python-modules/pyunifiprotect/default.nix
+++ b/pkgs/development/python-modules/pyunifiprotect/default.nix
@@ -33,7 +33,7 @@
 
 buildPythonPackage rec {
   pname = "pyunifiprotect";
-  version = "5.1.2";
+  version = "6.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     owner = "briis";
     repo = "pyunifiprotect";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DtQm6u3O0kdVJ23Ch+hJQ6HTOt5iAMdhCzC1K/oICWk=";
+    hash = "sha256-joecCtJfZKycI/iZ7iF2M19PvS1qK0j4ml5L5fOP/ZE=";
   };
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
