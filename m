From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-i18nfield: 1.9.4 -> 1.10.2
Date: Mon, 23 Dec 2024 01:32:36 +0000
Message-ID: <367512.patch.43ac760b301c@nixpkgs.nixlore.dev>
In-Reply-To: <367512@nixpkgs.nixlore.dev>
References: <367512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367512/commits/43ac760b301cc8928d3078fd12a70a9de6f4d201
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/raphaelm/django-i18nfield/compare/10488eb6c673be50e50387c76085a7c8d84e9157...1.10.2
---
 pkgs/development/python-modules/django-i18nfield/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-i18nfield/default.nix b/pkgs/development/python-modules/django-i18nfield/default.nix
index 0e9d10971293..9a4918ee168f 100644
--- a/pkgs/development/python-modules/django-i18nfield/default.nix
+++ b/pkgs/development/python-modules/django-i18nfield/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage {
   pname = "django-i18nfield";
-  version = "1.9.4";
+  version = "1.10.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
