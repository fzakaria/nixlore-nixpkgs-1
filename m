From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-js-asset: 2.2 -> 3.0.1
Date: Mon, 23 Dec 2024 00:59:43 +0000
Message-ID: <367509.patch.688ed600ec04@nixpkgs.nixlore.dev>
In-Reply-To: <367509@nixpkgs.nixlore.dev>
References: <367509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367509/commits/688ed600ec04b45629def5b8d3cc9382950ed546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matthiask/django-js-asset/compare/refs/tags/2.2...3.0.1
---
 pkgs/development/python-modules/django-js-asset/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-js-asset/default.nix b/pkgs/development/python-modules/django-js-asset/default.nix
index 7b1390ffbcbf..d9f1b3887b1f 100644
--- a/pkgs/development/python-modules/django-js-asset/default.nix
+++ b/pkgs/development/python-modules/django-js-asset/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-js-asset";
-  version = "2.2";
+  version = "3.0.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "matthiask";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-qAkE5ubzfTNO1LuMQXMW2Sot1cn/bhuXlWa/J/wD5SI=";
+    hash = "sha256-WBybDzGPoPbeUnrw6O41ton0x0rLjPcHBVMg1RZceWI=";
   };
 
   nativeBuildInputs = [ hatchling ];
