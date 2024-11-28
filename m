From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.haversine: 2.8.1 -> 2.9.0
Date: Thu, 28 Nov 2024 22:00:52 +0000
Message-ID: <359987.patch.504fcfb198a1@nixpkgs.nixlore.dev>
In-Reply-To: <359987@nixpkgs.nixlore.dev>
References: <359987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359987/commits/504fcfb198a120242aad30f4d25d6cd225cc348f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mapado/haversine/compare/refs/tags/v2.8.1...v2.9.0

Changelog: https://github.com/mapado/haversine/blob/v2.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/haversine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/haversine/default.nix b/pkgs/development/python-modules/haversine/default.nix
index 5264545cca5a..a406988c52f1 100644
--- a/pkgs/development/python-modules/haversine/default.nix
+++ b/pkgs/development/python-modules/haversine/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "haversine";
-  version = "2.8.1";
+  version = "2.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "mapado";
     repo = "haversine";
     rev = "refs/tags/v${version}";
-    hash = "sha256-MKOg2awpamupvuXstiH7VoIY4ax+hy2h2cFXDFKJ2mA=";
+    hash = "sha256-KqcDDQdAOnrmiq+kf8rLHy85rNnhatZTOzCCU91lOrU=";
   };
 
   nativeBuildInputs = [ setuptools ];
