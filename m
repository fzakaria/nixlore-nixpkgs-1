From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dssp: 4.4.10 -> 4.4.11
Date: Wed, 26 Feb 2025 12:50:58 +0000
Message-ID: <385248.patch.e2821e9ff0e2@nixpkgs.nixlore.dev>
In-Reply-To: <385248@nixpkgs.nixlore.dev>
References: <385248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385248/commits/e2821e9ff0e24f636a649c7a036f1097b0ffbf64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dssp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dssp/package.nix b/pkgs/by-name/ds/dssp/package.nix
index 6f569feda455..f746d83294a2 100644
--- a/pkgs/by-name/ds/dssp/package.nix
+++ b/pkgs/by-name/ds/dssp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dssp";
-  version = "4.4.10";
+  version = "4.4.11";
 
   src = fetchFromGitHub {
     owner = "PDB-REDO";
     repo = "dssp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YNYpHjp9kEszXvLF3RrNg6gYd4GPvfRVtdkUwJ89qOc=";
+    hash = "sha256-7L9pdKWDa/g/r+cuou2b0pqS559qwuwHBBhDDhvM7VE=";
   };
 
   nativeBuildInputs = [
