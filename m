From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] mealie: drop python-jose
Date: Tue, 07 May 2024 00:14:15 +0000
Message-ID: <309671.patch.193a5fe0edf1@nixpkgs.nixlore.dev>
In-Reply-To: <309671@nixpkgs.nixlore.dev>
References: <309671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309671/commits/193a5fe0edf1be0f15d6eb2f149187f774c698d6
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was replaced by pyjwt.
See https://github.com/mealie-recipes/mealie/pull/3521.
---
 pkgs/by-name/me/mealie/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 217acbd9f805..bc12adc093df 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -74,7 +74,6 @@ in python3Packages.buildPythonPackage rec {
     pyjwt
     pytesseract
     python-dotenv
-    python-jose
     python-ldap
     python-multipart
     python-slugify
