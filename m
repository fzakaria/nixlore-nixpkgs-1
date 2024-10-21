From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.djangorestframework: remove coreapi dependency
Date: Mon, 21 Oct 2024 07:38:18 +0000
Message-ID: <350172.patch.d52b5e4519f9@nixpkgs.nixlore.dev>
In-Reply-To: <350172@nixpkgs.nixlore.dev>
References: <350172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350172/commits/d52b5e4519f93f3bb1185a21271c5e068ae2c9a2
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using coreapi with this package is deprecated by upstream:
https://github.com/encode/django-rest-framework/pull/7519
---
 pkgs/development/python-modules/djangorestframework/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 108ec71a2978..153404d63c2b 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -12,7 +12,6 @@
   pytz,
 
   # optional-dependencies
-  coreapi,
   coreschema,
   django-guardian,
   inflection,
@@ -47,7 +46,6 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     complete = [
-      coreapi
       coreschema
       django-guardian
       inflection
