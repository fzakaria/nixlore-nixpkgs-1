From: "urioTV" <uriootv@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limo: 1.2 -> 1.2.2
Date: Mon, 05 May 2025 17:48:54 +0000
Message-ID: <404425.patch.884750800634@nixpkgs.nixlore.dev>
In-Reply-To: <404425@nixpkgs.nixlore.dev>
References: <404425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404425/commits/8847508006346d5615902741be8901d9f5771b26
X-GitHub-Login: urioTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index cb2724438713..2efce77c2cd4 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "limo";
-  version = "1.2";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "limo-app";
     repo = "limo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hgtqpP1H9+TAuP5b/Wvx4mqeYRKyaluMlyzHEmIgSqo=";
+    hash = "sha256-ZnGDEoZLKlbtAzPKg5dIisvV1pR+Usu6m71zRQBa9ig=";
   };
 
   patches = lib.optionals (!withUnrar) [
