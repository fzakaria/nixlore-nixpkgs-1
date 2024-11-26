From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.polyfactory: 2.18.0 -> 2.18.1
Date: Tue, 26 Nov 2024 13:20:16 +0000
Message-ID: <359283.patch.b9e2cc9f6910@nixpkgs.nixlore.dev>
In-Reply-To: <359283@nixpkgs.nixlore.dev>
References: <359283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359283/commits/b9e2cc9f6910186326dc84496cce1949d16730e1
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
