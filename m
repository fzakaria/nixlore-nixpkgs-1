From: "Jaakko Paju" <36770267+JPaju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metals: 1.4.0 -> 1.4.1
Date: Sat, 16 Nov 2024 21:44:34 +0000
Message-ID: <356577.patch.a0ebf50e9f00@nixpkgs.nixlore.dev>
In-Reply-To: <356577@nixpkgs.nixlore.dev>
References: <356577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356577/commits/a0ebf50e9f0020da413ecb2865c9187df57fc42b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f4b5b0228f7d0772f4b0ebc4ee65bba4385342b)
---
 pkgs/by-name/me/metals/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 3247018038cc..7a84f3b8c1d5 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "metals";
-  version = "1.4.0";
+  version = "1.4.1";
 
   deps = stdenv.mkDerivation {
     name = "${pname}-deps-${version}";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-mmsCdv3zSwsaA00I5sQVy0V4fl1GytdgjVjs2r6x32Q=";
+    outputHash = "sha256-CVAPjeTYuv0w57EK/IldJcGz8mTQnyCGAjaUf6La2rU=";
   };
 
   nativeBuildInputs = [ makeWrapper setJavaClassPath ];
