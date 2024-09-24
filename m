From: "Jannic" <37243923+jmholzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update python-packages.nix
Date: Tue, 24 Sep 2024 22:55:22 +0000
Message-ID: <344322.patch.1d726b1d0e6d@nixpkgs.nixlore.dev>
In-Reply-To: <344322@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322/commits/1d726b1d0e6d1b7b92986dc171488b3e71e4ec41
X-GitHub-Login: jmholzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 696a16f844ee..b862cf612bae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16843,6 +16843,10 @@ self: super: with self; {
 
   ultraheat-api = callPackage ../development/python-modules/ultraheat-api { };
 
+  ultralytics_thop = callPackage ../development/python-modules/ultralytics_thop {
+    inherit (self) pythonOlder setuptools wheel buildPythonPackage fetchPypi numpy torch;
+  };
+
   umalqurra = callPackage ../development/python-modules/umalqurra { };
 
   umap-learn = callPackage ../development/python-modules/umap-learn { };
