From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages.standard-library: 2.1.1 -> 2.2
Date: Wed, 15 Jan 2025 13:10:12 +0000
Message-ID: <374055.patch.234fc5736199@nixpkgs.nixlore.dev>
In-Reply-To: <374055@nixpkgs.nixlore.dev>
References: <374055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374055/commits/234fc573619993655456702bb7c6718b1f4dcbe8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/standard-library/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
index a9315c34274c..f05158d56a1c 100644
--- a/pkgs/development/libraries/agda/standard-library/default.nix
+++ b/pkgs/development/libraries/agda/standard-library/default.nix
@@ -8,13 +8,13 @@
 
 mkDerivation rec {
   pname = "standard-library";
-  version = "2.1.1";
+  version = "2.2";
 
   src = fetchFromGitHub {
     repo = "agda-stdlib";
     owner = "agda";
     rev = "v${version}";
-    hash = "sha256-4HfwNAkIhk1yC/oSxZ30xilzUM5/22nzbUSqTjcW5Ng=";
+    hash = "sha256-/Fy5EOSbVNXt6Jq0yKSnlNPW4SYfn+eCTAYFnMZrbR0=";
   };
 
   nativeBuildInputs = [ (ghcWithPackages (self: [ self.filemanip ])) ];
