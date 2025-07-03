From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.bim: 1.1.7 -> 1.1.8
Date: Thu, 03 Jul 2025 07:57:04 +0000
Message-ID: <422000.patch.3a094b9cb063@nixpkgs.nixlore.dev>
In-Reply-To: <422000@nixpkgs.nixlore.dev>
References: <422000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422000/commits/3a094b9cb0638c24ea13439616d8f74cba49bba1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/bim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/bim/default.nix b/pkgs/development/octave-modules/bim/default.nix
index 37896a9ad797..f9218e310c2b 100644
--- a/pkgs/development/octave-modules/bim/default.nix
+++ b/pkgs/development/octave-modules/bim/default.nix
@@ -8,13 +8,13 @@
 
 buildOctavePackage rec {
   pname = "bim";
-  version = "1.1.7";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "carlodefalco";
     repo = "bim";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-HNN6wFDBFsTj4gUQetODsNDbZK4sAFpUL43Q4+kKI6k=";
+    sha256 = "sha256-nK/VZ+thMuMU5RBiNYpzylOuVxKbcfSyrXZfka5+g4I=";
   };
 
   requiredOctavePackages = [
