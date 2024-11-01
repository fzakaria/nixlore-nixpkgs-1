From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] empty-epsilon: 2024.06.20 -> 2024.08.09
Date: Fri, 01 Nov 2024 22:36:03 +0000
Message-ID: <353008.patch.b4832813864c@nixpkgs.nixlore.dev>
In-Reply-To: <353008@nixpkgs.nixlore.dev>
References: <353008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353008/commits/b4832813864c4d7e84f3cbeed6d6061013c6dc4f
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/empty-epsilon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
index 3a9a38992f9e..5408d1f340d9 100644
--- a/pkgs/by-name/em/empty-epsilon/package.nix
+++ b/pkgs/by-name/em/empty-epsilon/package.nix
@@ -2,8 +2,8 @@
 
 let
   version = {
-    seriousproton = "2024.06.20";
-    emptyepsilon = "2024.06.20";
+    seriousproton = "2024.08.09";
+    emptyepsilon = "2024.08.09";
     basis-universal = "v1_15_update2";
   };
 
@@ -22,7 +22,7 @@ let
       owner = "daid";
       repo = "SeriousProton";
       rev = "EE-${version.seriousproton}";
-      hash = "sha256-byLk4ukpj+s74+3K+1wzRTXhe4pKkH0pOSYeVs94muc=";
+      hash = "sha256-B7BUe5rtN/eABJwkuSyn+h1lIHuV/tZUNcGXTyaWIr4=";
     };
 
     nativeBuildInputs = [ cmake ];
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     owner = "daid";
     repo = "EmptyEpsilon";
     rev = "EE-${version.emptyepsilon}";
-    hash = "sha256-YTZliu1o3LFab43DqmSk/cifxRWZMPxdV4gNoNy8LEk=";
+    hash = "sha256-DxaasUyJa8n0ha8RqAfEnqCVELs5Or0zvIOgcK75TnU=";
   };
 
   nativeBuildInputs = [ cmake ];
