From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: 0-unstable-2025-05-29 -> 0-unstable-2025-07-01
Date: Fri, 04 Jul 2025 20:38:19 +0000
Message-ID: <422518.patch.d37a03b24920@nixpkgs.nixlore.dev>
In-Reply-To: <422518@nixpkgs.nixlore.dev>
References: <422518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422518/commits/d37a03b2492026c8f32b09b89ce20c0602bffee7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attic-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index f97093594ff0..5ba0bab1690c 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -17,13 +17,13 @@ let
 in
 rustPlatform.buildRustPackage {
   pname = "attic";
-  version = "0-unstable-2025-05-29";
+  version = "0-unstable-2025-07-01";
 
   src = fetchFromGitHub {
     owner = "zhaofengli";
     repo = "attic";
-    rev = "ce9373715fe3fac7a174a65a7e6d6baeba8cb4f9";
-    hash = "sha256-CvaKOUq8G10sghKpZhEB2UYjJoWhEkrDFggDgi7piUI=";
+    rev = "896ad88fa57ad5dbcd267c0ac51f1b71ccfcb4dd";
+    hash = "sha256-V0EPQNsQko1a8OqIWc2lLviLnMpR1m08Ej00z5RVTfs=";
   };
 
   nativeBuildInputs = [
