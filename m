From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mealie: 3.31.0 -> 3.33.0
Date: Sat, 12 Dec 2026 17:18:13 +0000
Message-ID: <601429.patch.df377a707fc5@nixpkgs.nixlore.dev>
In-Reply-To: <601429@nixpkgs.nixlore.dev>
References: <601429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601429/commits/df377a707fc59f0f7a722ba6bed37ec0d7f89e63
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 848a8450e3b3..79e9555e7102 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -20,12 +20,12 @@
 let
   pnpm = pnpm_12;
 
-  version = "3.31.0";
+  version = "3.33.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-12/yaK3gZprx5/uXCf8BIMCNU7tg6ironjyH0ln6Cj4=";
+    hash = "sha256-lCBhOu0Dhun9O2ttdX+z0OclGFlqdmIkJCE8bUFZcDk=";
   };
 
   frontend = stdenv.mkDerivation (finalAttrs: {
@@ -49,7 +49,7 @@ let
       inherit (finalAttrs) version src;
       sourceRoot = "${finalAttrs.src.name}/frontend";
       fetcherVersion = 5;
-      hash = "sha256-9y9ZJOb+Rx2QPDHlbkVwLRC0b61n7zVvWiEGffLAFYk=";
+      hash = "sha256-GMmqBccGFvHU5R5DR8N4HXputG1oQLsQzULrT/uRoak=";
     };
 
     env = {
@@ -120,6 +120,9 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       itsdangerous
       jinja2
       lxml
+      meteorjson
+      meteorjson-orjson
+      odfpy
       openai
       orjson
       paho-mqtt
@@ -131,7 +134,9 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       pydantic-settings
       pyhumps
       pyjwt
+      pypdf
       python-dateutil
+      python-docx
       python-dotenv
       python-ldap
       python-multipart
@@ -141,6 +146,7 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       recipe-scrapers
       requests
       sqlalchemy
+      striprtf
       text-unidecode
       typing-extensions
       tzdata
