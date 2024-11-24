From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.equinox: 0.11.8 -> 0.11.9
Date: Sun, 24 Nov 2024 15:03:30 +0000
Message-ID: <358731.patch.cd0c48f3f663@nixpkgs.nixlore.dev>
In-Reply-To: <358731@nixpkgs.nixlore.dev>
References: <358731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358731/commits/cd0c48f3f6633e474077c06b792bbd1399d7ac3f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/equinox/compare/refs/tags/v0.11.8...v0.11.9

Changelog: https://github.com/patrick-kidger/equinox/releases/tag/v0.11.9
---
 pkgs/development/python-modules/equinox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index b1cdd8d36fb0..8b9b57a6c8b3 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "equinox";
-  version = "0.11.8";
+  version = "0.11.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "equinox";
     rev = "refs/tags/v${version}";
-    hash = "sha256-lZb2NobSELz8kviPd4Z8PPEEaydaEC5Z6eb9pzC7Ki8=";
+    hash = "sha256-7RVhSdvD96oRUk6cGRS1rET4ztqjBnGfzJObjE+MioU=";
   };
 
   build-system = [ hatchling ];
