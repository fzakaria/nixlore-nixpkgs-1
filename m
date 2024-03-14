From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensycl: 0.9.4 -> 24.10.0
Date: Thu, 14 Mar 2024 10:33:17 +0000
Message-ID: <295845.patch.b799e2d93e71@nixpkgs.nixlore.dev>
In-Reply-To: <295845@nixpkgs.nixlore.dev>
References: <295845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295845/commits/b799e2d93e710f1c273994c37d57a366bdfab7a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/opensycl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
index bdc36efcd069..1fb5a75d9b98 100644
--- a/pkgs/development/compilers/opensycl/default.nix
+++ b/pkgs/development/compilers/opensycl/default.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "OpenSYCL";
-  version = "0.9.4";
+  version = "24.10.0";
 
   src = fetchFromGitHub {
     owner = "OpenSYCL";
     repo = "OpenSYCL";
     rev = "v${version}";
-    sha256 = "sha256-5YkuUOAnvoAD5xDKxKMPq0B7+1pb6hVisPAhs0Za1ls=";
+    sha256 = "sha256-ZwHDiwv1ybC+2UhiOe2f7fnfqcul+CD9Uta8PT9ICr4=";
   };
 
   nativeBuildInputs = [
