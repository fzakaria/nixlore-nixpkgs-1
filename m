From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenmath: 338-unstable-2025-03-27 -> 338-unstable-2025-04-03
Date: Wed, 09 Apr 2025 11:17:34 +0000
Message-ID: <397336.patch.af417b98416d@nixpkgs.nixlore.dev>
In-Reply-To: <397336@nixpkgs.nixlore.dev>
References: <397336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397336/commits/af417b98416dd850bc67d3b7d049a2846fb11282
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenmath/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
index 7ab596da4e6b..ac943176d96a 100644
--- a/pkgs/by-name/ei/eigenmath/package.nix
+++ b/pkgs/by-name/ei/eigenmath/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "eigenmath";
-  version = "338-unstable-2025-03-27";
+  version = "338-unstable-2025-04-03";
 
   src = fetchFromGitHub {
     owner = "georgeweigt";
     repo = pname;
-    rev = "2e4f6f099e7a9984e3d34430f63bc0606f364dd9";
-    hash = "sha256-Bp7+0ykgUqELF3KE678pkGneZCDcIfqlZo2g12Nb+Qc=";
+    rev = "d12a72a9d6a01d0eaf84a8a9bfe255674b9ef1d3";
+    hash = "sha256-rmIxgLTXWN0lrtmdMp4morAjHbmhKiHv2WW6yGg8C7Q=";
   };
 
   checkPhase =
