From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.marshmallow: 3.26.1 -> 4.0.0
Date: Tue, 20 May 2025 23:00:54 +0000
Message-ID: <409223.patch.adcdfc00547b@nixpkgs.nixlore.dev>
In-Reply-To: <409223@nixpkgs.nixlore.dev>
References: <409223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409223/commits/adcdfc00547b69b621e8c687b8635765165a8802
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marshmallow-code/marshmallow/blob/4.0.0/CHANGELOG.rst
---
 pkgs/development/python-modules/marshmallow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
index 4b67ac402089..11ae572237e9 100644
--- a/pkgs/development/python-modules/marshmallow/default.nix
+++ b/pkgs/development/python-modules/marshmallow/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "marshmallow";
-  version = "3.26.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marshmallow-code";
     repo = "marshmallow";
     tag = version;
-    hash = "sha256-l5pEhv8D6jRlU24SlsGQEkXda/b7KUdP9mAqrZCbl38=";
+    hash = "sha256-oG+TW+K8bSPLntCIP1L696q4XPZgdVdoJA1WMQ1cEUI=";
   };
 
   nativeBuildInputs = [ flit-core ];
