From: =?utf-8?q?Deividas_Pauk=C5=A1t=C4=97?= <81613945+KaiserCalm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ols: 0-unstable-2025-01-04 -> 0-unstable-2025-01-28
Date: Fri, 31 Jan 2025 14:13:12 +0000
Message-ID: <378276.patch.c11bf42c3d32@nixpkgs.nixlore.dev>
In-Reply-To: <378276@nixpkgs.nixlore.dev>
References: <378276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378276/commits/c11bf42c3d32d15dce673bc5cc571bda19f9e1b6
X-GitHub-Login: deivpaukst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index d2a8a23e91e0..d8b0661fd305 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "ols";
-  version = "0-unstable-2025-01-04";
+  version = "0-unstable-2025-01-28";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
-    rev = "3589fe03d7124c9058dc69bcc21aa85910367cfe";
-    hash = "sha256-eF66PXABJaOsBPqHKyRkbif4fbaPbiOPyIVXPfwj/o4=";
+    rev = "a71caaac9f8ac113d81fc714a41c9b9e96d1fee7";
+    hash = "sha256-aUQKbZOrxDdUGORY2Rr2Drfxi0Q+dZZQSBCkJ+XQhcE=";
   };
 
   postPatch = ''
