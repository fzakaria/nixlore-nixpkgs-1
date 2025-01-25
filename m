From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.txtai: 8.1.0 -> 8.2.0
Date: Sat, 25 Jan 2025 00:08:21 +0000
Message-ID: <376547.patch.e40b15c75304@nixpkgs.nixlore.dev>
In-Reply-To: <376547@nixpkgs.nixlore.dev>
References: <376547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376547/commits/e40b15c75304eb74c184b5c396407262677006f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 67b0d6544539..76314fbe393a 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -87,7 +87,7 @@
   pytestCheckHook,
 }:
 let
-  version = "8.1.0";
+  version = "8.2.0";
   ann = [
     annoy
     hnswlib
@@ -227,7 +227,7 @@ buildPythonPackage {
     owner = "neuml";
     repo = "txtai";
     tag = "v${version}";
-    hash = "sha256-12EeYzZEHUS5HVxpKlTnV6mwnnOw1pQVG0f0ID/Ugik=";
+    hash = "sha256-fMzCYw9eqlpGI5FKoyYyxT17EhUFmFP9lrCn/LFC6ks=";
   };
 
   build-system = [ setuptools ];
