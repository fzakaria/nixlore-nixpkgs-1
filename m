From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: 2.13.0 -> 2.13.1
Date: Sun, 04 May 2025 05:30:53 +0000
Message-ID: <404052.patch.9e1b520590ce@nixpkgs.nixlore.dev>
In-Reply-To: <404052@nixpkgs.nixlore.dev>
References: <404052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404052/commits/9e1b520590ce455daa8f9f95fee90dc11899fd4b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://mail.gnu.org/archive/html/man-db-announce/2025-05/msg00000.html
---
 pkgs/by-name/ma/man-db/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index d8d645113287..553184f5f846 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -22,11 +22,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "man-db";
-  version = "2.13.0";
+  version = "2.13.1";
 
   src = fetchurl {
     url = "mirror://savannah/man-db/man-db-${version}.tar.xz";
-    hash = "sha256-gvBzn09hqrXrk30jTeOwFOd3tVOKKMvTFDPEWuCa77k=";
+    hash = "sha256-iv67b362u4VCkpRYhB9cfm8kDjDIY1jB+8776gdsh9k=";
   };
 
   outputs = [
