From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asfa: 0.10.0 -> 0.10.0-1
Date: Tue, 09 Jul 2024 08:37:21 +0000
Message-ID: <325780.patch.f473aa4dfba5@nixpkgs.nixlore.dev>
In-Reply-To: <325780@nixpkgs.nixlore.dev>
References: <325780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325780/commits/f473aa4dfba51d4e7d5d5826a7ed42eac1a16a04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asfa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
index 846ce5ef176a..428a4e4fda42 100644
--- a/pkgs/by-name/as/asfa/package.nix
+++ b/pkgs/by-name/as/asfa/package.nix
@@ -10,19 +10,19 @@
   installShellFiles,
 }:
 let
-  version = "0.10.0";
+  version = "0.10.0-1";
   src = fetchFromGitHub {
     owner = "obreitwi";
     repo = "asfa";
     rev = "v${version}";
-    hash = "sha256-MnhnwtZmPFhOuiqNiaxJnPu88JOdlpvyVy0YGphblBc=";
+    hash = "sha256-ARdUlACxmbjmOTuNW2oiVUcfd5agR4rcp9aMQYUAYsw=";
   };
 in
 rustPlatform.buildRustPackage {
   pname = "asfa";
   inherit version src;
 
-  cargoHash = "sha256-/bRBP/NzcNOXl/nANeOYouUAo3NNbtbV9fxIJrNajYQ=";
+  cargoHash = "sha256-pzCTqVUo3LEpR3hmTPKDwvgtUJZ+tsArbi0HDlY2Cy8=";
 
   outputs = [
     "out"
