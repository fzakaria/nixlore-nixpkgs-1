From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] chore: use package version from official website
Date: Sun, 04 May 2025 23:25:25 +0000
Message-ID: <404242.patch.8138fe80344d@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/8138fe80344d7a15ad66c568843370993abab104
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalar/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 71e28fc777c5..3cf58a2e720e 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -11,10 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "scalar";
-  version = "0-unstable-2025-05-04";
+  version = "0.1.188";
 
   src = fetchurl {
     url = "https://download.scalar.com/linux/deb/x64";
+    name = "scalar-app-${version}amd64.deb";
     hash = "sha256-ZziTuqCuJcgRBLeF8ipXhI1vUmzfckvaEtA5BiYuCnA=";
   };
 
