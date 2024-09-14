From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nanosvg: unstable-2022-12-04 -> 0-unstable-2023-12-30
Date: Sat, 14 Sep 2024 08:27:29 +0000
Message-ID: <341773.patch.65406cc71556@nixpkgs.nixlore.dev>
In-Reply-To: <341773@nixpkgs.nixlore.dev>
References: <341773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341773/commits/65406cc71556c1eb5eea20d2db1efc8e07ba2a5d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nanosvg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nanosvg/default.nix b/pkgs/development/libraries/nanosvg/default.nix
index 8ef5085d819d..29861777889b 100644
--- a/pkgs/development/libraries/nanosvg/default.nix
+++ b/pkgs/development/libraries/nanosvg/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "nanosvg";
-  version = "unstable-2022-12-04";
+  version = "0-unstable-2023-12-30";
 
   src = fetchFromGitHub {
     owner = "memononen";
     repo = "nanosvg";
-    rev = "9da543e8329fdd81b64eb48742d8ccb09377aed1";
-    hash = "sha256-VOiN6583DtzGYPRkl19VG2QvSzl4T9HaynBuNcvZf94=";
+    rev = "93ce879dc4c04a3ef1758428ec80083c38610b1f";
+    hash = "sha256-ZtenaXJqMZr2+BxYENG1zUoQ+Qoxlxy0m/1YfJBKAFk=";
   };
 
   nativeBuildInputs = [ cmake ];
