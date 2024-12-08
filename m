From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.polyfactory: 2.18.0 -> 2.18.1
Date: Sun, 08 Dec 2024 06:20:00 +0000
Message-ID: <363077.patch.3ce6302e40a0@nixpkgs.nixlore.dev>
In-Reply-To: <363077@nixpkgs.nixlore.dev>
References: <363077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363077/commits/3ce6302e40a0b6e2e0e0bbff2d93c000de36b541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9e2cc9f6910186326dc84496cce1949d16730e1)
---
 pkgs/development/python-modules/polyfactory/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index 8dbe673ba693..d0adce39c0cd 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage rec {
   pname = "polyfactory";
-  version = "2.18.0";
+  version = "2.18.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version pname;
-    hash = "sha256-BNi01JhuQGzUwWzAHou3Rwg4QtV6XA26Y6Ie5e91umY=";
+    hash = "sha256-F8nbGK/k+4192OW6KW5p2g/PfQ87Y9GEDrENE1rtWq0=";
   };
 
   build-system = [ hatchling ];
