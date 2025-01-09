From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pycfmodel: fix disabledTests
Date: Thu, 09 Jan 2025 12:39:09 +0000
Message-ID: <372359.patch.e2f680915554@nixpkgs.nixlore.dev>
In-Reply-To: <372359@nixpkgs.nixlore.dev>
References: <372359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372359/commits/e2f68091555432fb162404d1f02b8d3b10639793
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycfmodel/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index a92578c6ea0b..4abf2d44196e 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -44,7 +44,6 @@ buildPythonPackage rec {
     "test_loose_ip"
     "test_extra_fields_not_allowed_s3_bucket"
     "test_raise_error_if_invalid_fields_in_resource"
-    ""
   ];
 
   pythonImportsCheck = [ "pycfmodel" ];
