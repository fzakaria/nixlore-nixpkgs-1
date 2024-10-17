From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] python312Packages.pystac: pytest-cov -> pytest-cov-stub
Date: Thu, 17 Oct 2024 16:40:51 +0000
Message-ID: <349324.patch.d5886a2e3166@nixpkgs.nixlore.dev>
In-Reply-To: <349324@nixpkgs.nixlore.dev>
References: <349324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349324/commits/d5886a2e3166ed668a4581182b1d6647c46fcf5e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystac/default.nix b/pkgs/development/python-modules/pystac/default.nix
index c97862176e26..3f118b581a5c 100644
--- a/pkgs/development/python-modules/pystac/default.nix
+++ b/pkgs/development/python-modules/pystac/default.nix
@@ -7,7 +7,7 @@
 
   html5lib,
   jsonschema,
-  pytest-cov,
+  pytest-cov-stub,
   pytest-mock,
   pytest-recording,
   python-dateutil,
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     html5lib
     jsonschema
     pytestCheckHook
-    pytest-cov
+    pytest-cov-stub
     pytest-mock
     pytest-recording
     requests-mock
