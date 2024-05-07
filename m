From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mealie: add authlib, pillow-heif, pydantic-settings, pyjwt deps
Date: Tue, 07 May 2024 00:14:14 +0000
Message-ID: <309671.patch.8c92b3e076dd@nixpkgs.nixlore.dev>
In-Reply-To: <309671@nixpkgs.nixlore.dev>
References: <309671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309671/commits/8c92b3e076dd7d6f4e744c599114154388de6247
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* authlib was required in v1.4.0
  (https://github.com/mealie-recipes/mealie/pull/3280)
* pillow-heif was required in v1.5.0
  (https://github.com/mealie-recipes/mealie/pull/3409)
* pydantic-settings was required in v1.3.0
  (https://github.com/mealie-recipes/mealie/pull/3134 - same PR as
  pydantic v2 bump)
* pyjwt was required in v1.6.0
  (https://github.com/mealie-recipes/mealie/pull/3521)
---
 pkgs/by-name/me/mealie/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 5a9b67b1e7f2..217acbd9f805 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -54,6 +54,7 @@ in python3Packages.buildPythonPackage rec {
     aniso8601
     appdirs
     apprise
+    authlib
     bcrypt
     extruct
     fastapi
@@ -66,8 +67,11 @@ in python3Packages.buildPythonPackage rec {
     paho-mqtt
     passlib
     pillow
+    pillow-heif
     psycopg2
+    pydantic-settings
     pyhumps
+    pyjwt
     pytesseract
     python-dotenv
     python-jose
