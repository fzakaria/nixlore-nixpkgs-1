From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python313Packages.axis: provide typing-extensions
Date: Mon, 27 Jan 2025 09:04:24 +0000
Message-ID: <377253.patch.9fb2ddc0ad82@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/9fb2ddc0ad82979225ab757222585c79653c7518
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/axis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index c5a5cbce8c7a..c141ef5c3551 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -9,6 +9,7 @@
   packaging,
   pythonOlder,
   setuptools,
+  typing-extensions,
   xmltodict,
 }:
 
@@ -40,6 +41,7 @@ buildPythonPackage rec {
     httpx
     orjson
     packaging
+    typing-extensions
     xmltodict
   ];
 
