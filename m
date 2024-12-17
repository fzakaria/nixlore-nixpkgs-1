From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblo: 0.31 -> 0.32
Date: Tue, 17 Dec 2024 12:07:29 +0000
Message-ID: <365887.patch.a01cab513a00@nixpkgs.nixlore.dev>
In-Reply-To: <365887@nixpkgs.nixlore.dev>
References: <365887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365887/commits/a01cab513a00540e688e97f887853f7af382222f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index 71483dc24d42..a983ace49fac 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liblo";
-  version = "0.31";
+  version = "0.32";
 
   src = fetchurl {
     url = "mirror://sourceforge/liblo/liblo/${version}/${pname}-${version}.tar.gz";
-    sha256 = "0l67rkdhfa8cffa0nynql3lh2xlbn1454h6qxhjddp1029p48krb";
+    sha256 = "sha256-XfBfKgOV/FrJD2tTi4yCuyGUFAb9GnCnZcczakfXAgg=";
   };
 
   doCheck = false; # fails 1 out of 3 tests
