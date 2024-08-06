From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iroh: 0.21.0 -> 0.22.0
Date: Tue, 06 Aug 2024 15:25:17 +0000
Message-ID: <332745.patch.48c269f92685@nixpkgs.nixlore.dev>
In-Reply-To: <332745@nixpkgs.nixlore.dev>
References: <332745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332745/commits/48c269f9268590ba174f1e74dcadc2ee0615bce7
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/applications/networking/iroh/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
index c976b7f82628..1ee1979e515d 100644
--- a/pkgs/applications/networking/iroh/default.nix
+++ b/pkgs/applications/networking/iroh/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "iroh";
-  version = "0.21.0";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
-    repo = pname;
+    repo = "iroh";
     rev = "v${version}";
-    hash = "sha256-g/x5lVVrm1NrJbqmhza/wryEwuXHh1tDBf+x6vL+2n0=";
+    hash = "sha256-5jAlRqI1TqAlYPzVc6zhmnr6g/ugSgzmeWNPHaDfRsg=";
   };
 
-  cargoHash = "sha256-Sp2yMF/M3SuNB1DDQ79Lau5IxtSM1NPLJi9TnHWqnuc=";
+  cargoHash = "sha256-CFOMwTeIKZCqJjRU4Bcl+rtvfw3yFUNr5gnZbMJpMFU=";
 
   buildInputs = lib.optionals stdenv.isDarwin (
     with darwin.apple_sdk.frameworks; [
