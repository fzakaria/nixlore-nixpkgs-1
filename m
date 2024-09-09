From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.geoparquet: fix typo
Date: Mon, 09 Sep 2024 16:44:28 +0000
Message-ID: <340818.patch.b9a93e0c2b12@nixpkgs.nixlore.dev>
In-Reply-To: <340818@nixpkgs.nixlore.dev>
References: <340818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340818/commits/b9a93e0c2b12327801e3d741ec7e19394d0f5dd5
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoparquet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geoparquet/default.nix b/pkgs/development/python-modules/geoparquet/default.nix
index ce50e2484c2d..d4b54610c506 100644
--- a/pkgs/development/python-modules/geoparquet/default.nix
+++ b/pkgs/development/python-modules/geoparquet/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage {
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
-  pythonImportCheck = "geoparquet";
+  pythonImportsCheck = [ "geoparquet" ];
 
   doCheck = false; # no tests
 
