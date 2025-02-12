From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edgedb: 6.1.1 -> 6.1.2
Date: Wed, 12 Feb 2025 13:25:26 +0000
Message-ID: <381452.patch.91db543d57e5@nixpkgs.nixlore.dev>
In-Reply-To: <381452@nixpkgs.nixlore.dev>
References: <381452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381452/commits/91db543d57e53dbcbe414db3a641b2bec7b64d58
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/edgedb/edgedb-cli/releases/tag/v6.1.2

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/ed/edgedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edgedb/package.nix b/pkgs/by-name/ed/edgedb/package.nix
index 52c76368ba9e..9348ca320028 100644
--- a/pkgs/by-name/ed/edgedb/package.nix
+++ b/pkgs/by-name/ed/edgedb/package.nix
@@ -16,19 +16,19 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "edgedb";
-  version = "6.1.1";
+  version = "6.1.2";
 
   src = fetchFromGitHub {
     owner = "edgedb";
     repo = "edgedb-cli";
     tag = "v${version}";
-    hash = "sha256-cNjt66CTJq3q1leuQ7z1WreJVG0gdUmMW+pH+FozFz0=";
+    hash = "sha256-7epi7cF6u3Y/Fomcd1+lQfIIRKzuqL6Qk3gTZGZnjv8=";
     fetchSubmodules = true;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-fAr/cTF8LqLAxbKW1Vq4H8fFX1kUa/rZDSVz3/wl44E=";
+    hash = "sha256-Iq960LU3Xxu5LHBENsZ48diPVJrdTHxtChtSp7yghCw=";
   };
 
   nativeBuildInputs = [
