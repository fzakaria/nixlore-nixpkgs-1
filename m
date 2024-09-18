From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/36] jrl-cmakemodules: update to 0-unstable-2024-09-17
Date: Wed, 18 Sep 2024 08:11:52 +0000
Message-ID: <342751.patch.5eacb43e8f0e@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/5eacb43e8f0e17b474c947d89f59eeb772310f8f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 8dc01688de66..8ad3f29eac2e 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "jrl-cmakemodules";
-  version = "0-unstable-2024-08-05";
+  version = "0-unstable-2024-09-17";
 
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
-    rev = "88d3cb561d1f9faa3c6281da7b2b8d6aa76b04d5";
-    hash = "sha256-3Su/tGtV39/tto1Hs5sgGgjpFWkBCvI2SZKqBIIDAjA=";
+    rev = "31e46019beda968ba9e516ad645a951c64256eed";
+    hash = "sha256-pe21tE0ngUYGhEuGSI71TMdwyqTmZhc53hPKHngkTGQ=";
   };
 
   nativeBuildInputs = [ cmake ];
