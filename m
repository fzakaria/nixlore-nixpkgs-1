From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.bim: 1.1.6 -> 1.1.7
Date: Tue, 03 Jun 2025 20:23:07 +0000
Message-ID: <413710.patch.1693054e48c6@nixpkgs.nixlore.dev>
In-Reply-To: <413710@nixpkgs.nixlore.dev>
References: <413710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413710/commits/1693054e48c68b8304ccf47f08566ab2553382be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/bim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/octave-modules/bim/default.nix b/pkgs/development/octave-modules/bim/default.nix
index 676b982f68d8..37896a9ad797 100644
--- a/pkgs/development/octave-modules/bim/default.nix
+++ b/pkgs/development/octave-modules/bim/default.nix
@@ -8,13 +8,13 @@
 
 buildOctavePackage rec {
   pname = "bim";
-  version = "1.1.6";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "carlodefalco";
     repo = "bim";
-    rev = "v${version}";
-    sha256 = "sha256-hgFb1KFE1KJC8skIaeT/7h/fg1aqRpedGnEPY24zZSI=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-HNN6wFDBFsTj4gUQetODsNDbZK4sAFpUL43Q4+kKI6k=";
   };
 
   requiredOctavePackages = [
